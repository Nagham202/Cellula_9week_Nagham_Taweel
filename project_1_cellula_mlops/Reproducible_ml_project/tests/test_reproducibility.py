"""Re-run the experiment from params.yaml and check that the results match the saved ones exactly.

Run from the project folder with: pytest
Works on any data version, e.g.: git checkout data-v1 && dvc checkout && pytest
Nothing is written to the project: new files go to a temporary folder, and nothing is logged to MLflow.
"""

import hashlib
import json

import pandas as pd
import pytest
import yaml
from sklearn.model_selection import train_test_split

import data_preprocessing
import evaluate
import train

DVC_LOCK_PATH = "dvc.lock"


def md5_of(path):
    with open(path, "rb") as f:
        return hashlib.md5(f.read()).hexdigest()


def md5_in_dvc_lock(stage, path):
    with open(DVC_LOCK_PATH) as f:
        lock = yaml.safe_load(f)
    for output in lock["stages"][stage]["outs"]:
        if output["path"] == path:
            return output["md5"]
    raise KeyError(f"{path} is not an output of stage {stage}")


def test_preprocessing_reproduces_the_same_data(tmp_path):
    params = data_preprocessing.load_params()
    settings = params["prepare"]

    # Same steps, in the same order, as data_preprocessing.main()
    df = pd.read_csv(data_preprocessing.RAW_PATH)
    df = data_preprocessing.remove_bad_rows(df, settings["min_price_per_sqft"], settings["max_price_per_sqft"])
    df = data_preprocessing.add_features(df)
    df = data_preprocessing.encode_location(df, settings["location_column"], settings["drop_columns"])
    train_df, test_df = train_test_split(df, test_size=settings["test_size"], random_state=params["seed"])

    train_df.to_csv(tmp_path / "train.csv", index=False)
    test_df.to_csv(tmp_path / "test.csv", index=False)

    assert md5_of(tmp_path / "train.csv") == md5_in_dvc_lock("prepare", data_preprocessing.TRAIN_PATH)
    assert md5_of(tmp_path / "test.csv") == md5_in_dvc_lock("prepare", data_preprocessing.TEST_PATH)


def test_training_reproduces_the_same_metrics():
    params = train.load_params()
    settings = params["train"]
    model_name = settings["model"]

    train_df = pd.read_csv(train.TRAIN_PATH)
    test_df = pd.read_csv(evaluate.TEST_PATH)

    model = train.build_model(model_name, settings.get(model_name, {}), params["seed"], settings["log_target"])
    model.fit(train_df.drop(columns=["price"]), train_df["price"])
    predictions = model.predict(test_df.drop(columns=["price"]))
    metrics = evaluate.compute_metrics(test_df["price"], predictions)

    with open(evaluate.METRICS_PATH) as f:
        saved_metrics = json.load(f)

    for name, saved_value in saved_metrics.items():
        # rel=1e-9 allows only tiny rounding differences in the last digits
        assert metrics[name] == pytest.approx(saved_value, rel=1e-9), name
