-- Exercise: Supercloud Customer
-- Link: https://datalemur.com/questions/supercloud-customer


WITH products_per_clients AS (
  SELECT 
  cu.customer_id, 
  COUNT(DISTINCT prod.product_category) AS product_count
  FROM customer_contracts AS cu
  JOIN products prod
    ON cu.product_id = prod.product_id
  GROUP BY cu.customer_id
)

SELECT 
customer_id
FROM productsPerClients
WHERE product_count = (
      SELECT COUNT(DISTINCT product_category) 
FROM products)
;
