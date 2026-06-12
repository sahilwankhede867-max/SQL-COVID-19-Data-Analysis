SELECT * 
FROM coviddeaths
WHERE continent IS NOT NULL
ORDER BY location, date;

SELECT location, date, population, total_cases, new_cases
FROM coviddeaths
WHERE continent IS NOT NULL 
ORDER BY location, date;

SELECT location, date, total_cases, total_deaths ,  (total_deaths / total_cases) * 100 AS death_percentage
FROM coviddeaths
WHERE continent IS NOT NULL
ORDER BY location, date;

SELECT location, date, total_cases, total_deaths, (total_deaths / total_cases) * 100 AS death_percentage
FROM coviddeaths
WHERE location = 'india'
AND continent IS NOT NULL
ORDER BY location, date;

SELECT location, date, total_cases, population, (population / total_cases) * 100 AS infection_rate
FROM coviddeaths
WHERE location= 'india'
AND  continent IS NOT NULL
ORDER BY location, date;

SELECT location, population, date, max(total_cases) AS highest_infection_rate, max((total_cases / population) * 100) AS max_infection_rate
FROM coviddeaths
WHERE continent IS NOT NULL
GROUP BY location, population
ORDER BY max_infection_rate DESC;

SELECT location, max(cast(total_deaths AS UNSIGNED)) AS total_death_count
FROM coviddeaths
WHERE continent IS NOT NULL
GROUP BY location, population
ORDER BY total_death_count DESC;

SELECT continent, max(CAST(total_deaths AS UNSIGNED)) AS total_death_count
FROM coviddeaths
WHERE continent IS NOT NULL
GROUP BY continent
ORDER BY total_death_count DESC;

SELECT sum(new_cases) AS total_cases, sum(cast(new_deaths AS unsigned)) AS total_deaths, sum(cast(new_deaths AS unsigned)) / sum(new_cases) * 100 AS global_death_percentage
FROM coviddeaths
WHERE continent IS NOT NULL;

SELECT `date`, sum(new_cases) AS total_cases, sum(cast(new_deaths AS unsigned)) AS total_deaths, SUM(cast(new_deaths AS unsigned)) / SUM(new_cases) * 100 AS global_death_rate
FROM coviddeaths
WHERE continent IS NOT NULL
GROUP BY date
ORDER BY date ;

SELECT dea.continent, dea.date, dea.location, dea.population, vac.new_vaccinations
FROM coviddeaths AS dea
JOIN covidvaccinations AS vac
	ON dea.location = vac.location
    AND dea.date = vac.date
WHERE dea.continent IS NOT NULL
ORDER BY dea.location, dea.date;    
SELECT *
FROM covidvaccinations;