---Top 5 Customers
SELECT
CONCAT(c.first_name,'',c.last_name) AS CustomerName,
SUM(f.sales_amount) AS Revenue
FROM gold.fact_sales f
JOIN gold.dim_customers c
  ON c.customer_key = f.customer_key
GROUP BY CONCAT(c.first_name,'',c.last_name)
order by Revenue DESC;


----Top products by Country
Select * FROM(
   SELECT
    c.Country,
    p.product_name,
    SUM(f.sales_amount) AS revenue,
    RANK() OVER(PARTITION BY c.country ORDER BY SUM(f.sales_amount) DESC) AS rnk
    FROM gold.fact_sales f
    JOIN gold.dim_customers c
    ON f.customer_key = c.customer_key
    JOIN gold.dim_products p
     ON f.product_key = p.product_key
    GROUP BY c.country, p.product_name
    )t
    WHERE RNK <=3;
