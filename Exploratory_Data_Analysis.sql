-- Exploratory Data Analysis

select *
from layoffs_staging2;

select max(total_laid_off), max(percentage_laid_off)
from layoffs_staging2;

select *
from layoffs_staging2
where percentage_laid_off = 1
order by funds_raised_millions desc;

select company, sum(total_laid_off)
from layoffs_staging2
group by company
order by 2 desc;

select min(`date`), max(`date`)
from layoffs_staging2;

select country, sum(total_laid_off)
from layoffs_staging2
group by country
order by 2 desc;

select *
from layoffs_staging2;

select year(`date`), sum(total_laid_off)
from layoffs_staging2
group by year(`date`)
order by 1 desc;

select stage, sum(total_laid_off)
from layoffs_staging2
group by stage
order by 2 desc;

select company, avg(percentage_laid_off)
from layoffs_staging2
group by company
order by 2 desc;

select substring(`date`,1,7) as `month`, sum(total_laid_off)
from layoffs_staging2
where substring(`date`,1,7) is not null
group by `month`
order by 1 asc;

with rolling_total as
(
select substring(`date`,1,7) as `month`, sum(total_laid_off) as total_off
from layoffs_staging2
where substring(`date`,1,7) is not null
group by `month`
order by 1 asc
)
select `month`, total_off
,sum(total_off) over(order by `month`) as rolling_total
from rolling_total;

select company, year(`date`), sum(total_laid_off)
from layoffs_staging2
group by company, year(`date`)
order by 3 desc;

WITH company_year (company, years, total_laid_off) as
(
select company, year(`date`), sum(total_laid_off)
from layoffs_staging2
group by company, year(`date`)
), company_year_rank as 
(
SELECT *, 
dense_rank() over(partition by years order by total_laid_off desc) as ranking
from company_year
where years is not null
)
select *
from company_year_rank
where ranking <= 5
;

SELECT * FROM layoffs_staging2;

SELECT COUNT(*) FROM layoffs_staging2 WHERE total_laid_off IS NULL;
SELECT COUNT(*) FROM layoffs_staging2 WHERE total_laid_off = 0;

-- Biggest single layoff
SELECT company, total_laid_off, `date`
FROM layoffs_staging2
ORDER BY total_laid_off DESC
LIMIT 1;

-- Companies that laid off 100% of staff
SELECT COUNT(*)
FROM layoffs_staging2
WHERE percentage_laid_off = 1;

SELECT stage, COUNT(*)
FROM layoffs_staging2
WHERE percentage_laid_off = 1
GROUP BY stage
ORDER BY 2 DESC;

SELECT industry, COUNT(*)
FROM layoffs_staging2
WHERE percentage_laid_off = 1
GROUP BY industry
ORDER BY 2 DESC;

-- Company with the most total layoffs
SELECT company, SUM(total_laid_off) AS total
FROM layoffs_staging2
GROUP BY company
ORDER BY total DESC
LIMIT 1;

-- Country with the most layoffs
SELECT country, SUM(total_laid_off) AS total
FROM layoffs_staging2
GROUP BY country
ORDER BY total DESC
LIMIT 1;

-- Date range
SELECT MIN(`date`), MAX(`date`)
FROM layoffs_staging2;

-- Year with the most layoffs
SELECT YEAR(`date`) AS yr, SUM(total_laid_off) AS total
FROM layoffs_staging2
GROUP BY yr
ORDER BY total DESC
LIMIT 1;

-- Funding stage with the most layoffs
SELECT stage, SUM(total_laid_off) AS total
FROM layoffs_staging2
GROUP BY stage
ORDER BY total DESC
LIMIT 1;

-- Month with the highest layoffs
SELECT SUBSTRING(`date`, 1, 7) AS `month`, SUM(total_laid_off) AS total
FROM layoffs_staging2
GROUP BY `month`
ORDER BY total DESC
LIMIT 1;


