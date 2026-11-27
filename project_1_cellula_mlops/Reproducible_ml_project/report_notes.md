# Report Notes: Reproducible ML Project (Week 9)

## Decisions

| # | Decision | Why |
|---|----------|-----|
| 1 | One Git repo for the whole week folder (`Cellula_9week_Nagham_Taweel/`), DVC initialized only inside `Reproducible_ml_project/` (`dvc init --subdir`) | The submission is one folder pushed to one GitHub repo. DVC supports subfolders. Rule: run `dvc` commands from inside `Reproducible_ml_project/`. |
| 2 | Folder layout: `Cellula_9week_Nagham_Taweel/project_1_cellula_mlops/{Linux_commands, Linux_research, Reproducible_ml_project}` | Follows the PDF's submission names exactly and matches my weekly repo naming. |
| 3 | Track the raw dataset with DVC right after downloading it (Step 1d), not later | The CSV is versioned from the start and can't be committed to Git by accident. |
| 4 | Virtual environment `.venv/` inside `Reproducible_ml_project/` | Only this project needs Python packages. |
| 5 | Linux assignments submitted as clean `.sh` scripts (one per assignment) in `Linux_commands/` | The mentor said shell scripts with the commands used are fine. Clean scripts are easier to read than a raw history dump. |
| 6 | `requirements.txt` pins only the 8 packages we import or run directly, with exact `==` versions | Short and readable. A full `pip freeze` would be 156 lines because MLflow and DVC pull in many sub-packages. Exact pins on the main libraries (especially scikit-learn) are what matter for getting the same results. |

## Steps log

### Step 1a: Folders, Git, venv
- Created the folder structure, ran `git init -b main` in the week folder, created `.venv` with Python 3.12.9.
- `.gitignore` ignores `.venv/`, `.DS_Store` (macOS only) and `__pycache__/`.

### Step 1b: requirements.txt
- Installed pandas 3.1.1, numpy 2.5.5, scikit-learn 1.9.1, matplotlib 3.11.2, pyyaml 6.0.4, mlflow 3.18.0, dvc 3.67.1, pytest 9.2.0.
- Checked that `pip install -r requirements.txt`, all imports, `dvc --version` and `mlflow --version` work.

### Step 1c: Download the dataset
- The Kaggle zip contains 3 files: `data.csv`, `output.csv`, `data.dat` (the same houses in JSON format).
- `data.csv` and `output.csv` are almost identical but differ in 2 rows (lines 4339–4340), where `output.csv` has different `sqft_living` values. In `data.csv`, `sqft_living = sqft_above + sqft_basement` holds for those rows (2700 = 1280 + 1420, 590 = 590 + 0), so `data.csv` is the consistent one. **We use only `data.csv`.**
- `data.csv` has 4600 houses + 1 header row, 18 columns.
- Download method: `curl` from Kaggle's public download URL. No account or API token needed, and `curl` + `unzip` come with macOS.

### Step 1d: DVC tracks the raw data
- `dvc init --subdir` (needed because the Git repo starts two folders higher), then `dvc add data/raw/data.csv`.
- The ticket `data/raw/data.csv.dvc` stores md5 `9cb2bcd4e66b982c4e6664e6eea1ab41`, size 526795. DVC wrote `/data.csv` into `data/raw/.gitignore`.

### Step 2: Data exploration
- Script `src/explore.py`; full findings in `reports/data_exploration.md`; plot `reports/price_distribution.png`.
- Key findings: no missing values or duplicates; 49 houses with price 0; 2 extreme price outliers ($26.6M for 1180 sqft, $12.9M for 2190 sqft); 2 houses with 0 bedrooms and 0 bathrooms; 195 houses "renovated before built"; `country` has 1 value, `street` is almost unique, `date` covers only 70 days; `sqft_living = sqft_above + sqft_basement` always; price skew 25.0 vs log(price) skew 0.33.
- Decision: exploration as a script + a written report (not a notebook), so there's nothing new to install and the findings are a document the mentor can read.

## Problems and fixes

- **The dataset was committed to Git by mistake.** The first commit was made before `dvc init`/`dvc add`, so `git add .` included `data.csv` and `housedata.zip` (nothing ignored them yet). Fix (before any push): `git rm --cached data/raw/data.csv` (untrack, keep the file), `git rm data/raw/housedata.zip`, then `dvc init --subdir` + `dvc add`, then `git commit --amend` to replace the commit so the CSV is not anywhere in Git history. `dvc add` refuses files that Git already tracks, so untracking had to come first. Lesson: run `dvc add` before the first `git add .`, and check `git status` before every commit.
- VS Code's "Select Interpreter" list didn't show `.venv`, because VS Code only looks for venvs at the top of the opened folder (ours is 2 levels down). Fix: "Enter interpreter path..." and point it to `.venv/bin/python`.

(none yet)

## Results

(filled in after training)
