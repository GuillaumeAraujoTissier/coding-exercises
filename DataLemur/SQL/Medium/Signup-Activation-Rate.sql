-- Exercise: Signup Activation Rate
-- Link: https://datalemur.com/questions/signup-confirmation-rate

with active AS (
  SELECT 
  em.email_id
  ,COUNT(tx.signup_action) as total_active
  FROM emails em 
  JOIN texts tx 
  ON em.email_id = tx.email_id
  WHERE tx.signup_action = 'Confirmed'
  GROUP BY em.email_id
  ), 

total AS ( 
  SELECT 
  em.email_id
  ,COUNT(tx.signup_action) as total_action
  FROM emails em 
  JOIN texts tx 
  ON em.email_id = tx.email_id
  GROUP BY em.email_id
)

SELECT 
ROUND(SUM(COALESCE(a.total_active, 0)) / SUM(t.total_action),2) AS confirm_rate
FROM total t 
LEFT JOIN active a
ON t.email_id = a.email_id
;
