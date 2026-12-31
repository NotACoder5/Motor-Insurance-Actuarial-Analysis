-- Motor Insurance Risk & Premium Analysis (Final SQL Analysis)

-- Combine annual actuary summary
SELECT year, SUM(total_claims) AS claims_amount, SUM(total_incurred) AS incurred_amount, 
	SUM(total_exposure) AS exposure_amount, SUM(total_premium) AS premium_amount,
	ROUND(SUM(total_claims)/SUM(total_exposure),4) AS claim_frequency,
	ROUND(SUM(total_incurred)/SUM(total_claims),2) AS claim_severity,
	ROUND(SUM(total_incurred)/SUM(total_exposure),2) AS pure_premium
FROM motor_insurance
GROUP BY year
ORDER BY year ASC;

-- Driver age risk analysis 
SELECT 
    CASE
        WHEN driver_age < 25 THEN 'Under 25'
        WHEN driver_age < 40 THEN '25-39'
        WHEN driver_age < 60 THEN '40-59'
        ELSE '60+'
    END AS age_group,
	COUNT(*) AS observations, SUM(total_claims) AS claims_amount, 
	ROUND(SUM(total_exposure),2) AS exposure_amount, ROUND(SUM(total_premium),2) AS premium_amount,
	ROUND(SUM(total_claims)/SUM(total_exposure),4) AS claim_frequency,
	ROUND(SUM(total_incurred)/SUM(total_claims),2) AS claim_severity,
	ROUND(SUM(total_incurred)/SUM(total_exposure),2) AS pure_premium
FROM motor_insurance
WHERE driver_age IS NOT NULL
GROUP BY age_group;