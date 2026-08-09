import pandas as pd
import numpy as np

np.random.seed(42)

n = 100

sources = ["LinkedIn", "Naukri", "Agency", "Referral", "Careers Page"]
roles = ["HR Specialist", "Data Analyst", "Software Engineer", "Sales Executive", "Marketing Specialist"]
departments = ["HR", "Analytics", "IT", "Sales", "Marketing"]
recruiters = ["Recruiter A", "Recruiter B", "Recruiter C", "Recruiter D"]

data = []

for i in range(1, n + 1):

    source = np.random.choice(sources)
    role_index = np.random.randint(len(roles))

    applied_date = pd.Timestamp("2025-01-01") + pd.Timedelta(
        days=np.random.randint(0, 90)
    )

    # Funnel probabilities
    screened = np.random.rand() < 0.70
    interview_1 = screened and np.random.rand() < 0.65
    interview_2 = interview_1 and np.random.rand() < 0.60
    offer = interview_2 and np.random.rand() < 0.60
    joined = offer and np.random.rand() < 0.70

    screened_date = (
        applied_date + pd.Timedelta(days=np.random.randint(1, 7))
        if screened else pd.NaT
    )

    interview_1_date = (
        screened_date + pd.Timedelta(days=np.random.randint(2, 8))
        if interview_1 else pd.NaT
    )

    interview_2_date = (
        interview_1_date + pd.Timedelta(days=np.random.randint(2, 8))
        if interview_2 else pd.NaT
    )

    offer_date = (
        interview_2_date + pd.Timedelta(days=np.random.randint(2, 7))
        if offer else pd.NaT
    )

    joining_date = (
        offer_date + pd.Timedelta(days=np.random.randint(5, 20))
        if joined else pd.NaT
    )

    salary = np.random.randint(30000, 90000)

    recruiter_hours = np.random.randint(2, 25)

    recruitment_cost = recruiter_hours * np.random.randint(30, 70)

    data.append([
        f"C{i:03d}",
        roles[role_index],
        departments[role_index],
        source,
        np.random.choice(recruiters),
        applied_date,
        screened_date,
        interview_1_date,
        interview_2_date,
        offer_date,
        joining_date,
        salary,
        recruiter_hours,
        recruitment_cost
    ])

columns = [
    "Candidate_ID",
    "Role",
    "Department",
    "Hiring_Source",
    "Recruiter",
    "Applied_Date",
    "Screened_Date",
    "Interview_1_Date",
    "Interview_2_Date",
    "Offer_Date",
    "Joining_Date",
    "Salary",
    "Recruiter_Hours",
    "Recruitment_Cost"
]

df = pd.DataFrame(data, columns=columns)

df.to_csv("data/recruitment_data.csv", index=False)

print("Dataset created successfully!")
print(df.head())
print(f"\nRows: {len(df)}")
