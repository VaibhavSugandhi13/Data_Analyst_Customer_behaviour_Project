select * from customers limit(15);
-- now we have to make a analysis from out data
-- q1. revenue generted total and male vs female
select gender, sum(purchase_amount) as revenue
from customers
group by gender

select sum(purchase_amount) as revenue
from customers
-- q2 a consumer purchase a product using a discount but bill is more than average bill

select customer_id , purchase_amount
from customers
where discount_applied = 'Yes' and purchase_amount >= (select avg(purchase_amount ) from customers)

-- q3 top 5 products with highest rating
select distinct(review_rating) , item_purchased 
from customers
order by review_rating desc
limit (5)

-- q4 compare average purchase amount between shippinh and express

select shipping_type , avg(purchase_amount) as average_purchasing
from customers
where shipping_type='Free Shipping' or shipping_type='Standard'
group by shipping_type

--q5 avg purchasing between subsription and non substription

select subscription_status , round(avg(purchase_amount),2) as aver_pur_subsr_amount
from customers
group by subscription_status

-- q6 top 5 product with having high percenatge of purchase of product by using coupon code or products jho chle hain cooupon ke wajah sain

select item_purchased , round(sum(purchase_amount),2) as total_purchase
from customers
where discount_applied='Yes'
group by item_purchased
order by total_purchase desc
limit(5)

-- q7. segment customer in the grp new , returning  , loyal based on the previous_purchase and count each number of segment 
select case when previous_purchases between 1 and 3 then 'New'
when previous_purchases between 3 and 10 then 'Regular'
when previous_purchases > 10  then 'Loyal'
else 'No purchase before' end as Nature_of_customer , count(customer_id) as Total_customer
from customers
group by Nature_of_customer
order by Total_customer
--q8 top 3 most purchase product in each category

WITH Product_Ranking AS (
    SELECT
        category,
        item_purchased,
        COUNT(*) AS total_purchases,
        ROUND(SUM(purchase_amount), 2) AS amount_spent,
        DENSE_RANK() OVER (
            PARTITION BY category
            ORDER BY COUNT(*) DESC
        ) AS product_rank
    FROM customers
    GROUP BY category, item_purchased
)
SELECT *
FROM Product_Ranking
WHERE product_rank <= 3
ORDER BY category, product_rank;

--q9. find the customer who have previous purchased 5 + times are subsription or not

select subscription_status , count(*) as customer_count
from customers
group by subscription_status
order by customer_count

--q10 revenue contribution in each age_group

select  count(*) as total_purchase , age_grp , round(sum(purchase_amount),2) as amount_buy
from customers
group by age_grp
order by amount_buy



