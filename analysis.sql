USE mydatabase;
SELECT * FROM mytable;

-- 1. Total revenue by gender
select gender, sum(purchase_amount) as total_revenue
from mytable
group by gender;

-- 2. Customers who received discount and spent above average
select customer_id,purchase_amount
from mytable
where discount_applied = 'Yes' and purchase_amount >= (select avg(purchase_amount) from mytable);

-- 3. Top 5 products based on average review rating
select item_purchased,round(avg(review_rating),2) as average_review_rating
from mytable
group by item_purchased
order by avg(review_rating) desc
limit 5;

-- 4. Average purchase amount by shipping type (Standard & Express)
select shipping_type, round(avg(purchase_amount),2)
from mytable
where shipping_type in ('standard','Express')
group by shipping_type;

-- 5. Customer count, average spend, and total revenue by subscription status
select subscription_status, count(customer_id)as tot_customers,
round(avg(purchase_amount),2)as avdspend,round(sum(purchase_amount),2)as revenue
from mytable
group by subscription_status
order by avdspend,revenue desc;

-- 6. Discount usage rate per product
select item_purchased,
round(100 * sum(case when discount_applied = 'Yes' then 1 Else 0 End)/count(*),2) as discount_rate
from mytable
group by item_purchased
order by discount_rate desc
limit 5;

-- 7. Customer segmentation based on previous purchases
with customer_type as (
select customer_id,previous_purchases,
case
when previous_purchases = 1 then 'New'
when previous_purchases between 2 and 10 then 'Returning'
else 'Loyal' end as customer_segment
from mytable
)
select customer_segment,count(*) as numberofcustomers
from customer_type
group by customer_segment;


-- 8. Top 3 products in each category using window function
select category,item_purchased,totalpurchase,rnkcat
from
(select item_purchased,category,count(*) as totalpurchase,
row_number()over(partition by category order by count(customer_id) desc) as rnkcat
from mytable
group by category,item_purchased)t
where rnkcat<=3;


-- 9. Subscription status for customers with more than 5 previous purchases
select subscription_status,count(customer_id)
from mytable
where  previous_purchases>5
group by subscription_status;

select * from mytable;

-- 10. Revenue by age group
select age_group,sum(purchase_amount)as revenue
from mytable
group by age_group 
order by revenue desc;



 
 
