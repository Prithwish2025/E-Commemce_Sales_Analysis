# Setup Guide

How to run this project end to end: Python notebooks, MySQL analysis, and the Power BI dashboard.

## Prerequisites

| Tool | Version | Needed for |
|---|---|---|
| Python | 3.10 or newer | Notebooks |
| Git | any | Cloning the repo |
| MySQL | 8.0 | SQL analysis (optional) |
| Power BI Desktop | latest (Windows only) | Dashboard (optional) |

## 1. Get the project

```bash
git clone https://github.com/Prithwish2025/E-Commemce_Sales_Analysis.git
cd E-Commemce_Sales_Analysis
```

If you rename the repository, update the URL and folder name above.

## 2. Set up the Python environment

Choose **one** of the options below.

### Option A: Conda / Anaconda

```bash
conda env create -f environment.yml
conda activate ecommerce-analytics
```

### Option B: venv + pip

```bash
python -m venv .venv

# Windows
.venv\Scripts\activate
# macOS / Linux
source .venv/bin/activate

pip install -r requirements.txt
```

## 3. Run the notebooks

```bash
jupyter lab
```

Run the notebooks **in this order**:

1. `notebooks/data_cleaning.ipynb`: reads `data/raw/Sample - Superstore.csv` and writes `data/processed/superstore_clean.csv`.
2. `notebooks/exploratory_data_analysis.ipynb`: reads the cleaned file and saves the charts to `screenshots/`.

The notebooks use relative paths such as `../data/raw/`, so they must run with `notebooks/` as the working directory. JupyterLab does this automatically when you open a notebook from its file browser. In VS Code, check that the notebook's working directory is its own folder.

The cleaned CSV is already included in the repo, so you can skip step 1 and go straight to the EDA notebook.

## 4. Set up the SQL database (optional)

The queries in `sql/ecommerce_analytics.sql` run against a MySQL table called `sales`.

1. Open `sql/setup_database.sql` and replace `FULL/PATH/TO` in the `LOAD DATA` statement with the full path to `data/processed/superstore_clean.csv`. Use forward slashes, even on Windows.
2. Run the script in MySQL Workbench or the command line:

   ```bash
   mysql --local-infile=1 -u root -p < sql/setup_database.sql
   ```

3. Confirm the verification query at the bottom of the script returns:

   | Check | Expected |
   |---|---|
   | Rows | 9,994 |
   | Orders | 5,009 |
   | Units sold | 37,873 |
   | Total sales | 2,297,201 |
   | Total profit | 286,397 |

4. Run the queries in `sql/ecommerce_analytics.sql` (skip its first two lines, `CREATE DATABASE` and `USE`, since the setup script already did that).

### Enable LOCAL INFILE

If you see `Loading local data is disabled`:

- Run `SET GLOBAL local_infile = 1;` as an admin user.
- Start the client with `--local-infile=1` (command line), or in MySQL Workbench open **Edit Connection > Advanced > Others** and add `OPT_LOCAL_INFILE=1`.
- Alternatively, skip the `LOAD DATA` statement and use the **Table Data Import Wizard**: right-click the `sales` table in Workbench, choose *Table Data Import Wizard*, and select `superstore_clean.csv`.

## 5. Open the Power BI dashboard (optional)

1. Open `powerbi/ecommerce_dashboard.pbix` in Power BI Desktop.
2. If you see a "file not found" or data refresh error, go to **Transform data > Data source settings**, choose **Change Source**, and point it to `data/processed/superstore_clean.csv` on your machine.
3. Click **Refresh**.

## Troubleshooting

| Problem | Fix |
|---|---|
| `FileNotFoundError` in a notebook | The notebook is running from the wrong folder. Open it through JupyterLab, or set the working directory to `notebooks/`. |
| `UnicodeDecodeError` reading the raw CSV | Keep `encoding="latin-1"`, as in `data_cleaning.ipynb`. The raw file is not UTF-8. |
| `ModuleNotFoundError` | Activate your environment, then run `pip install -r requirements.txt` again. |
| MySQL column errors on `sub-category` | Keep the backticks around `` `sub-category` `` and `` `profit_margin(%)` ``. |
| Duplicate-row warnings | The dataset has one exact duplicate row (order `US-2014-150119`). It is kept so row counts match the source (9,994). |

## Project layout

```
data/
  raw/            original Superstore CSV
  processed/      cleaned CSV used by the notebooks, SQL and Power BI
notebooks/        data_cleaning.ipynb, exploratory_data_analysis.ipynb
sql/              setup_database.sql, ecommerce_analytics.sql
powerbi/          ecommerce_dashboard.pbix
screenshots/      charts exported from the EDA notebook
requirements.txt  pip dependencies
```
