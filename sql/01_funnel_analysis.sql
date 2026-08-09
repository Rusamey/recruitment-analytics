-- 1. Overall Recruitment Funnel

SELECT
    COUNT(*) AS total_candidates,
    COUNT(Screened_Date) AS screened_candidates,
    COUNT(Interview_1_Date) AS interview_1_candidates,
    COUNT(Interview_2_Date) AS interview_2_candidates,
    COUNT(Offer_Date) AS offered_candidates,
    COUNT(Joining_Date) AS joined_candidates
FROM recruitment_data;
-- 2. Funnel Conversion Rates

SELECT
    COUNT(*) AS total_candidates,

    ROUND(
        100.0 * COUNT(Screened_Date) / COUNT(*),
        1
    ) AS screening_rate,

    ROUND(
        100.0 * COUNT(Interview_1_Date) / COUNT(Screened_Date),
        1
    ) AS interview_1_conversion,

    ROUND(
        100.0 * COUNT(Interview_2_Date) / COUNT(Interview_1_Date),
        1
    ) AS interview_2_conversion,

    ROUND(
        100.0 * COUNT(Offer_Date) / COUNT(Interview_2_Date),
        1
    ) AS offer_conversion,

    ROUND(
        100.0 * COUNT(Joining_Date) / COUNT(Offer_Date),
        1
    ) AS joining_conversion

FROM recruitment_data;
-------
SELECT
    Hiring_Source,
    COUNT(*) AS total_candidates,
    COUNT(Joining_Date) AS joined_candidates
FROM recruitment_data
GROUP BY Hiring_Source;
-------
SELECT
    Hiring_Source,
    COUNT(*) AS total_candidates,
    COUNT(Joining_Date) AS joined_candidates,
    ROUND(
        100.0 * COUNT(Joining_Date) / COUNT(*),
        1
    ) AS join_rate
FROM recruitment_data
GROUP BY Hiring_Source;
-- 3. Channel Performance

SELECT
    Hiring_Source,
    COUNT(*) AS total_candidates,
    COUNT(Joining_Date) AS joined_candidates,
    ROUND(
        100.0 * COUNT(Joining_Date) / COUNT(*),
        1
    ) AS join_rate,
    SUM(Recruitment_Cost) AS total_cost,
    AVG(Recruiter_Hours) AS avg_recruiter_hours
FROM recruitment_data
GROUP BY Hiring_Source
ORDER BY join_rate DESC;
-- 4. Cost per Hire by Channel

SELECT
    Hiring_Source,
    COUNT(*) AS total_candidates,
    COUNT(Joining_Date) AS joined_candidates,
    SUM(Recruitment_Cost) AS total_cost,
    ROUND(
        1.0 * SUM(Recruitment_Cost) / COUNT(Joining_Date),
        0
    ) AS cost_per_hire
FROM recruitment_data
GROUP BY Hiring_Source
ORDER BY cost_per_hire ASC;
-- 5. Recruiter Efficiency by Channel

SELECT
    Hiring_Source,
    COUNT(Joining_Date) AS joined_candidates,
    SUM(Recruiter_Hours) AS total_recruiter_hours,
    ROUND(
        1.0 * SUM(Recruiter_Hours) / COUNT(Joining_Date),
        1
    ) AS hours_per_hire
FROM recruitment_data
GROUP BY Hiring_Source
ORDER BY hours_per_hire ASC;