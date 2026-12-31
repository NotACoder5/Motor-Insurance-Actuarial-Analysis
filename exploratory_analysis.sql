-- Calculating the total claims, incurred, exposure, and premium
SELECT year, SUM(total_claims) AS claims_amount, SUM(total_incurred) AS incurred_amount, 
	SUM(total_exposure) AS exposure_amount, SUM(total_premium) AS premium_amount
FROM motor_insurance
GROUP BY year
ORDER BY year ASC;

-- Calculating the claim frequency per year
SELECT year, ROUND(SUM(total_claims)/SUM(total_exposure),4) AS claim_frequency
FROM motor_insurance
GROUP BY year
ORDER BY year ASC;

-- Calculating claim severity per year 
SELECT year, ROUND(SUM(total_incurred)/SUM(total_claims),2) AS claim_severity
FROM motor_insurance
GROUP BY year
ORDER BY year ASC;

-- Calculating pure premium per year 
SELECT year, ROUND(SUM(total_incurred)/SUM(total_exposure),2) AS pure_premium
FROM motor_insurance
GROUP BY year
ORDER BY year ASC;

