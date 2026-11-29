## BAN 5003 Final Project: Movie Runtime, Audience Sentiment, and Cast/Directors That Buck the Trend

**BAN 5003: Data Management and Analytics Integration**  
Timothy Mackay

This repo holds all the SQL queries, Python notebook code, output tables, charts, and AI prompt logs for my BAN 5003 Movies project. Starting from the raw MovieLens and TMDB files (`9,082` movies and `99,810` user ratings), the workflow narrows down to **3,455** regular-length movies (`60–210` minutes) that have at least `5` user reviews. From there, the notebook checks how movie runtime and genre relate to audience ratings, and finds which directors and top actors consistently "buck the trend" by beating the average score expected for their runtime and genre.


## 1. Install

Clone the repo, set up a Python virtual environment, and install the exact packages from `requirements.txt`:

```bash
git clone https://github.com
cd mackay_tim_ban5003_sem_project_movies
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```
## 2. Data Load

The raw CSV files sit in `data/` (`movies_metadata.csv`, `ratings.csv`, `links.csv`, `credits_curated.csv`, and `keywords_curated.csv`). Since `ratings.csv` has one row per individual user review (`99,810` rows), it gets grouped up to one row per movie (`movieId`) before merging with `movies_metadata.csv` and `credits_curated.csv`.

All SQL queries live in `.sql` files inside `sql/` and are loaded directly by Python using DuckDB:
* `sql/sql_abt.sql` — Groups user ratings by `movieId`, filters for runtimes between `60` and `210` minutes with at least `5` reviews, and joins `credits_curated.csv` and `keywords_curated.csv` (`3,455` movies).

* `sql/genre_runtime_summary.sql` — Checks average/median runtime and average user rating for each primary genre.
* `sql/abt_validation.sql` — Double-checks that the saved `outputs/movies_final_abt.csv` has the right row count and no duplicate `movieId` keys.

## 3. Run the Analysis

1. Open `notebooks/ban5003project.ipynb` in VS Code or Jupyter using the `.venv` kernel.
2. Click **Kernel → Restart & Run All** so every cell runs cleanly from top to bottom.
3. To export the finished notebook to an HTML file in `reports/`, run:
   ```bash
   jupyter nbconvert --to html notebooks/ban5003project.ipynb --output-dir reports
   ```

## 4. Where Results Live

* `notebooks/ban5003project.ipynb` — Main analysis notebook
* `outputs/movies_final_abt.csv` — Final cleaned dataset (`3,455` movies × `18` columns)
* `outputs/movies_data_dictionary.csv` — Column descriptions for the final ABT
* `outputs/movies_model_metrics.csv` — Baseline vs. predictive model scores
* `outputs/standout_directors.csv` & `outputs/standout_cast.csv` — Top 10 standout directors and actors beating runtime/genre expectations
* `outputs/*.png` — Runtime and standout director/cast charts
* `ai/prompts/2026-11-29_standout_directors_summary.md` — Structured AI prompt, raw reply, and edits
* `reports/ban5003project.html` — Exported HTML notebook report

## Academic Integrity & AI Use Disclosure

* Commits are pushed step-by-step across the project timeline rather than all at once.
* The final markdown cell in `notebooks/ban5003project.ipynb` (**AI Use Disclosure**) documents what AI tools were used and how.

