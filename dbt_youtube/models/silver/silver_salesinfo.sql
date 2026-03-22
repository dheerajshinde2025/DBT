
WITH sales AS (
SELECT 
    sales_id,
    product_sk,
    customer_sk,
    net_amount,
    {{ multiply('unit_price','quantity') }} AS calculated_gross_amount

FROM
    {{ ref('bronze_sales') }}
),

customer AS (
SELECT
    customer_sk,
    gender
FROM 
    {{ ref('bronze_customer') }}
),
product AS (
SELECT
    product_sk,
    product_name,
    category,
    list_price

FROM 
    {{ ref('bronze_product') }}

),

CTE AS (
SELECT
    sales.sales_id,
    sales.product_sk,
    sales.customer_sk,
    sales.net_amount,
    sales.calculated_gross_amount,
    customer.gender,
    product.product_name,
    product.category,
    product.list_price

FROM sales
JOIN customer ON sales.customer_sk = customer.customer_sk
JOIN product ON sales.product_sk = product.product_sk
)

SELECT
    category,
    gender,
    sum(calculated_gross_amount) AS total_amount

FROM 
    CTE

GROUP BY 
    category,
    gender

ORDER BY 
    total_amount DESC

