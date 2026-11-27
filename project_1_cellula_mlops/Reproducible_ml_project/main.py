"""Run the whole pipeline (prepare -> train -> evaluate) with DVC and print the results.

DVC is the real orchestrator: it skips stages whose inputs didn't change and keeps
dvc.lock in sync with the outputs. This file is a one-command shortcut for it.
Run from the project folder with the virtual environment active: python main.py
"""

import json
import subprocess
import sys

METRICS_PATH = "reports/metrics.json"


def main():
    result = subprocess.run(["dvc", "repro"])
    if result.returncode != 0:
        sys.exit("dvc repro failed, see the messages above")

    with open(METRICS_PATH) as f:
        metrics = json.load(f)

    print("\nTest set results:")
    for name, value in metrics.items():
        print(f"  {name}: {value:,.4f}" if name == "r2" else f"  {name}: {value:,.0f}")


if __name__ == "__main__":
    main()
