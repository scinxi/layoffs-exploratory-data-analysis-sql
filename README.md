# Layoffs Exploratory Data Analysis with MySQL

## Overview
This is the second part of my layoffs project. In the [first project](https://github.com/scinxi/layoffs-data-cleaning-sql) I cleaned the raw layoffs dataset. In this one I use the cleaned data to explore it with SQL and find patterns: which companies, countries, industries and time periods had the biggest layoffs.

The goal is to practice exploratory data analysis (EDA) using only SQL, without any visualization tools.

## Dataset
- **File:** [layoffs_cleaned.csv](layoffs_cleaned.csv) (the cleaned table `layoffs_staging2` from my data cleaning project)
- **Original source:** [Alex The Analyst's MySQL series](https://github.com/AlexTheAnalyst/MySQL-YouTube-Series/blob/main/layoffs.csv)
- **Size:** 1,995 rows and 9 columns

| Column | Description |
|---|---|
| `company` | Name of the company |
| `location` | City where the layoff happened |
| `industry` | Industry the company belongs to |
| `total_laid_off` | Number of employees laid off |
| `percentage_laid_off` | Percentage of the company's workforce laid off |
| `date` | Date of the layoff |
| `stage` | Funding stage of the company |
| `country` | Country of the company |
| `funds_raised_millions` | Funds raised by the company, in millions (USD) |

## Tools Used
- MySQL
- MySQL Workbench

## Analysis Process
The full code is in [Exploratory_Data_Analysis.sql](Exploratory_Data_Analysis.sql). I explored the data in these steps:

### 1. Basic exploration
- Checked the maximum `total_laid_off` and `percentage_laid_off` to see how big the layoffs got.
- Found the companies that laid off **100%** of their employees (`percentage_laid_off = 1`) and sorted them by `funds_raised_millions`, to see which well-funded companies still went under.
- Checked the date range of the data with `MIN()` and `MAX()`.

### 2. Grouping and totals
Using `GROUP BY` with `SUM()`, I looked at total layoffs by:
- **Company**
- **Country**
- **Year**
- **Funding stage**

I also checked the **average percentage laid off** per company.

### 3. Monthly trend and rolling total
- Used `SUBSTRING(date, 1, 7)` to pull out the year and month, then summed the layoffs for each month.
- Put that in a **CTE** and used `SUM() OVER (ORDER BY month)` to calculate a **rolling total**, so I could see how layoffs built up over time.

### 4. Top 5 companies per year
- Summed the layoffs by company and year in a CTE.
- Used `DENSE_RANK() OVER (PARTITION BY years ORDER BY total_laid_off DESC)` to rank the companies inside each year.
- Filtered to `ranking <= 5` to get the top 5 companies for every year.

## Key Findings

- **Biggest single layoff:** 12,000 employees (Google)
- **Companies that laid off 100% of staff:** 116 records, and about 47% (55) were early-stage startups (Seed, Series A or B). They came from many industries, with Retail, Food and Finance at the top.
- **Company with the most total layoffs:** Amazon, with 18,150
- **Country with the most layoffs:** United States, with 256,559
- **Date range of the data:** 2020-03-11 to 2023-03-06
- **Year with the most layoffs:** 2022, with 160,661 (2023 only covers the first two months of the year, so it isn't a full-year comparison)
- **Funding stage with the most layoffs:** Post-IPO, with a total of 204,132 (these are large public companies)
- **Month with the highest layoffs:** January 2023, with a total of 84,714

**Data notes:** 378 rows have a missing `total_laid_off`, so they aren't counted in the totals above.

## Repository Structure
```
├── layoffs_cleaned.csv
├── Exploratory_Data_Analysis.sql
└── README.md
```

## How to Run
1. Create a schema in MySQL Workbench and import `layoffs_cleaned.csv` as a table called `layoffs_staging2`. (Or follow my [data cleaning project](https://github.com/scinxi/layoffs-data-cleaning-sql) to create the same table yourself.)
2. Open `Exploratory_Data_Analysis.sql`.
3. Run the queries one at a time and check the output of each.

## What I Learned
- Using `GROUP BY` and aggregate functions to summarize data
- Pulling year and month from a date with `YEAR()` and `SUBSTRING()`
- Writing CTEs to break a bigger query into smaller steps
- Window functions: rolling totals with `SUM() OVER` and ranking with `DENSE_RANK()`
- How to ask questions of a dataset and turn them into queries

## Author
**Muhammad Haziq Fahmi bin Abdullah**
Mathematics student, Universiti Teknologi Malaysia (UTM)
[GitHub](https://github.com/scinxi) | [LinkedIn](https://www.linkedin.com/in/haziqfahmiabdullah)

Based on [Alex The Analyst's Learn SQL Beginner to Advanced in Under 4 Hours](https://youtu.be/OT1RErkfLNQ).
