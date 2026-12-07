-- Exercise: Top Three Salaries
-- Link: https://datalemur.com/questions/sql-top-three-salaries

with top3 AS (
  SELECT 
  emp.name 
  ,emp.department_id
  ,emp.salary
  ,DENSE_RANK() OVER( 
      PARTITION BY department_id 
      ORDER BY salary DESC
      ) AS rank
  FROM employee emp
)

SELECT 
dept.department_name
,top.name 
,top.salary
FROM top3 top
JOIN department dept
ON dept.department_id = top.department_id 
WHERE rank <= 3
ORDER BY 
  dept.department_name ASC,
  top.salary DESC,
  top.name ASC;
; 
