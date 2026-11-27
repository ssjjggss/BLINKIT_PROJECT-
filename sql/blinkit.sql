
SELECT * FROM blinkit.blinkit_orders; 
SELECT round(SUM(order_total),2) as Total_Revenue FROM blinkit.blinkit_orders;


-- What is the monthly revenue growth?
with monthly as (SELECT date_format(order_date,'%y-%m') as months, round(SUM(order_total),2) as Sales FROM blinkit.blinkit_orders
group by date_format(order_date,'%y-%m')
order by months)
select *,
lag(sales) over(order by months) as nextMonth,
round(
	(sales - lag(sales) over(order by months))*100 /
NULLIF(LAG(sales) OVER (ORDER BY months), 0),2) as groth
from monthly
order by groth desc;-- highest groth 23-04
-- Which payment method is most popular?
select payment_method ,count(*) as popularity from  blinkit.blinkit_orders
group by payment_method 
order by popularity desc; -- cash 
-- Who are the highest-spending customers?
select customer_id , round(sum(order_total)) as sum_value from blinkit.blinkit_orders
group by customer_id
order by sum_value desc
limit 10 ;

SELECT * FROM blinkit.blinkit_customers;
select customer_id , sum(avg_order_value) as sum_value from blinkit.blinkit_customers
group by customer_id
order by sum_value desc
limit 10 ;
-- Which customer segment generates the highest revenue? 
 
 select b1.customer_segment as segments,round(sum(b2.order_total)) as total_order
 from blinkit.blinkit_customers b1 join blinkit.blinkit_orders b2
 on b1.customer_id  =b2.customer_id 
 group by segments
 order by total_order desc;
 -- What percentage of customers place repeat orders? 
with  repeat_table as (select customer_id, count(*)  as repeated
 from blinkit.blinkit_orders b2
group by customer_id
order by repeated desc )
select count(*) as total_customer,
sum(case when repeated >1 then 1 else 0 end) as repeat_customer,
round(sum(case when repeated >1 then 1 else 0 end)/ count(*) *100,2) as repeated_percentage
from repeat_table ;
-- Products
-- Which categories generate the highest revenue?
SELECT count(*) FROM blinkit.blinkit_order_items;
SELECT count(*) FROM blinkit.blinkit_products;

select p2.category,
COUNT(DISTINCT p1.order_id) AS total_orders,
sum(p1.quantity) as Quantity,
round(sum(p1.quantity* unit_price),2) as revenue 
from blinkit.blinkit_order_items p1 join blinkit.blinkit_products p2 
on p1.product_id = p2.product_id
group by p2.category
order by revenue desc
limit 5
;
-- - Which brands perform best?

select p2.brand ,
COUNT(DISTINCT p1.order_id) AS total_orders,
sum(p1.quantity) as Quantity,
round(sum(p1.quantity*p1.unit_price),2) AS sales 
from blinkit.blinkit_order_items p1 join blinkit.blinkit_products p2 
on p1.product_id = p2.product_id
group by p2.brand 
order by sales desc
limit 5 ;
-- - Which products have the highest margins?
SELECT product_name ,max(margin_percentage) as margin FROM blinkit.blinkit_products
group by product_name
order by margin desc
limit 10;
SELECT * FROM blinkit.blinkit_products
limit 2;
SELECT
    product_id,
    product_name,
    price,
    mrp,
    ROUND(mrp - price, 2) AS margin_amount,
    margin_percentage
FROM blinkit.blinkit_products
ORDER BY margin_amount DESC
LIMIT 10;
-- Delivery
-- What percentage of orders are delivered late? 
SELECT * FROM blinkit.blinkit_delivery_performance limit 2;

SELECT count(*) as total, 
sum(case when delivery_status <> "On Time" then 1 else 0 end) as late_delvery,
round(sum((case when delivery_status <> "On Time" then 1 else 0 end )*100)/count(*)) as late_percentage
FROM blinkit.blinkit_delivery_performance ;
-- What is the average delivery time?
SELECT delivery_status ,avg(delivery_time_minutes) FROM blinkit.blinkit_delivery_performance 
group by delivery_status ;
-- - Which delivery partners have the highest delay rates?
SELECT delivery_partner_id,ROUND(AVG(delivery_time_minutes), 2) AS avg_delay_minutes FROM blinkit.blinkit_delivery_performance 
group by delivery_partner_id
order by avg_delay_minutes desc
limit 5;

-- Inventory
-- - Which products have the highest damaged stock?
SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(i.damaged_stock) AS total_damaged,
    SUM(i.stock_received) AS total_received,
    ROUND(SUM(i.damaged_stock) * 100.0 / NULLIF(SUM(i.stock_received), 0), 2) AS damage_rate_percent
FROM blinkit.blinkit_inventory AS i
JOIN blinkit.blinkit_products AS p
    ON i.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_damaged DESC
LIMIT 10;

-- - Which products receive the most inventory?
SELECT p1.product_id,p2.product_name,count(*) as inventory_recod,sum(p1.stock_received) as stocks
FROM blinkit.blinkit_inventory p1 join blinkit.blinkit_products p2
on p1.product_id = p2.product_id
group by product_id ,p2.product_name
order by stocks desc
limit 5;

-- - Which products have low minimum stock thresholds?

SELECT
    p.product_id,
    p.product_name,
    p.min_stock_level,
    p.shelf_life_days,
    SUM(oi.quantity) AS units_sold
FROM blinkit.blinkit_products AS p
JOIN blinkit.blinkit_order_items AS oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.min_stock_level, p.shelf_life_days
ORDER BY p.min_stock_level ASC, units_sold DESC
LIMIT 5;
-- Marketing and feedback
-- - Which campaigns generate the highest ROAS?
SELECT 
	campaign_name,
	count(*) as records,
    round(sum(spend)) as spends,
    round(sum(revenue_generated),2) as generatedrevenue ,
    round(sum(roas),2) as roass 
    FROM blinkit.blinkit_marketing_performance
group by campaign_name
order by roass   desc 
limit 5;
-- - Which marketing channels have the best conversion rate?
SELECT
    channel,
    COUNT(*) AS records,
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks,
    SUM(conversions) AS total_conversions,
    ROUND(SUM(clicks) * 100.0 / NULLIF(SUM(impressions), 0), 2) AS click_through_rate_percent,
    ROUND(SUM(conversions) * 100.0 / NULLIF(SUM(clicks), 0), 2) AS click_to_conversion_percent,
    ROUND(SUM(conversions) * 100.0 / NULLIF(SUM(impressions), 0), 2) AS impression_to_conversion_percent
FROM blinkit.blinkit_marketing_performance
GROUP BY channel
ORDER BY click_to_conversion_percent DESC;
-- - What is the average customer rating?
SELECT
    COUNT(*) AS total_reviews,
    ROUND(AVG(rating), 2) AS avg_rating,
    MIN(rating) AS lowest_rating,
    MAX(rating) AS highest_rating
FROM blinkit.blinkit_customer_feedback;
SELECT
    feedback_category,
    COUNT(*) AS negative_reviews,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS percent_of_negative
FROM blinkit.blinkit_customer_feedback
WHERE sentiment = 'Negative'
GROUP BY feedback_category
ORDER BY negative_reviews DESC;
SELECT * FROM blinkit.blinkit_inventory;
select * from blinkit.blinkit_products;
SELECT * FROM blinkit.blinkit_inventory;
SELECT * FROM blinkit.blinkit_marketing_performance limit 2;
SELECT * FROM blinkit.blinkit_customer_feedback limit 2;


