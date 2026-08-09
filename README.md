# Recruitment Analytics: Funnel & Hiring Channel Performance

[![Python](https://img.shields.io/badge/Python-3.13-blue)](https://www.python.org/)
[![SQL](https://img.shields.io/badge/SQL-SQLite-orange)](https://www.sqlite.org/)
[![Pandas](https://img.shields.io/badge/Pandas-Data%20Analysis-purple)](https://pandas.pydata.org/)
[![Status](https://img.shields.io/badge/Status-Completed-success)]()

## Project Overview

This project analyzes the recruitment funnel and evaluates the performance of different hiring channels using **Python and SQL**.

The analysis focuses on candidate conversion, recruitment costs, recruiter effort, and channel efficiency to identify actionable insights for recruitment decision-making.

The project uses a simulated Applicant Tracking System (ATS) dataset containing **100 candidates** across five recruitment channels.

## Business Questions

This analysis aims to answer the following questions:

- How many candidates progress through each stage of the recruitment funnel?
- Where does the largest candidate drop-off occur?
- Which recruitment channel generates the highest hiring conversion?
- Which channel has the lowest cost per hire?
- Which channel requires the least recruiter effort?
- Does the channel generating the most candidates also generate the most hires?
- Which recruitment channels should be prioritized or investigated further?

## Key Findings

### Recruitment Funnel

- **100** candidates entered the recruitment funnel.
- **13** candidates ultimately joined the company.
- The overall application-to-joining conversion rate was **13.0%**.
- The largest drop-off occurred between Application and Screening, with **34 candidates lost**.

### Hiring Channel Performance

- **Agency** achieved the highest join rate at **20.0%**.
- **LinkedIn** generated the highest candidate volume with **26 candidates**.
- **Agency** had the lowest cost per hire at approximately **3,225**.
- **Naukri** had the highest cost per hire at approximately **12,776**.
- **Agency** required the lowest recruiter effort at approximately **61.3 hours per hire**.
- **Naukri** required the highest recruiter effort at approximately **260 hours per hire**.

## Business Recommendations

1. **Prioritize Agency** as a high-performing recruitment channel based on conversion, cost efficiency, and recruiter effort.

2. **Continue using LinkedIn** for candidate volume while monitoring its cost efficiency.

3. **Investigate Naukri** due to its low conversion rate, high cost per hire, and high recruiter effort.

4. **Review the Careers Page candidate journey** to identify potential conversion barriers.

5. **Investigate the Application-to-Screening drop-off** to understand whether screening criteria or candidate quality is contributing to the loss of candidates.

6. **Expand future analysis** to include Quality of Hire, Time to Fill, Candidate Experience, and employee retention.

## Conclusion

The analysis demonstrates that the recruitment channel generating the most candidates is not necessarily the most effective.

Agency delivered the strongest overall performance across conversion rate, cost per hire, and recruiter effort.

This suggests that recruitment strategy should balance candidate volume with hiring quality, cost efficiency, and operational effort.

## Tools & Technologies

| Tool | Purpose |
|------|---------|
| **Python** | Data analysis and visualization |
| **Pandas** | Data manipulation and aggregation |
| **NumPy** | Numerical operations |
| **Matplotlib** | Data visualization |
| **Seaborn** | Statistical visualization |
| **SQL / SQLite** | Recruitment funnel and channel analysis |
| **Jupyter Notebook** | Exploratory analysis and documentation |
| **Git & GitHub** | Version control and project portfolio |

## Project Structure

```text

recruitment-analytics/
│
├── dashboard/
│
├── data/
│   ├── recruitment_data.csv
│   └── recruitment.db
│
├── notebooks/
│   └── 01_recruitment_analysis.ipynb
│
├── reports/
│   └── recruitment_insights.md
│
├── sql/
│   └── 01_funnel_analysis.sql
│
├── src/
│   ├── generate_data.py
│   └── create_database.py
│
└── README.md
```

## How to Run

### 1. Clone the repository

```bash
git clone https://github.com/Rusamey/recruitment-analytics.git
cd recruitment-analytics
```

### 2. Install dependencies

```bash
pip install -r requirements.txt
```

### 3. Generate the recruitment dataset

```bash
python src/generate_data.py
```

### 4. Create the SQLite database

```bash
python src/create_database.py
```

### 5. Run the analysis

Open `notebooks/01_recruitment_analysis.ipynb` and run the notebook cells sequentially.

## Analysis Components

### Recruitment Funnel Analysis

The recruitment funnel is evaluated across the following stages:

**Applied → Screened → Interview 1 → Interview 2 → Offered → Joined**

### Hiring Channel Analysis

Recruitment channels are compared using:

- Candidate volume
- Join rate
- Cost per hire
- Recruiter hours per hire

### Business Insights

The analysis translates recruitment data into actionable recommendations around:

- Channel prioritization
- Recruitment efficiency
- Screening optimization
- Cost management
- Recruiter workload

## 👤 Author

**Rumeysa Selçok**

People Analytics | HR Analytics | Data Analytics

- LinkedIn: [Rumeysa Selçok](www.linkedin.com/in/rumeysaselcok14)
- GitHub: [@Rusamey](https://github.com/Rusamey)

## Project Status

**Completed**

This project demonstrates an end-to-end recruitment analytics workflow using Python, SQL, SQLite, and Jupyter Notebook.