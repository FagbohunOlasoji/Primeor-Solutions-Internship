use [Primeor Solutions SQL Queries];
select count(*) from dbo.Primeor;
select top 5 * from dbo.Primeor;


--1. Top 10 profitable products
select top 10 product_name, round(sum(sales), 2) as total_sales, round(sum(profit), 2) as total_profit from Primeor
group by product_name
order by total_profit desc;


-- 2. Top 10 customers by sales
select top 10 customer_name, count(distinct order_id) as total_orders, round(sum(sales), 2) as total_sales, round(sum(profit), 2) as total_profit from Primeor
group by customer_name
order by total_sales desc;

-- 3. Region-wise total sales
select region, round(sum(sales), 2) as total_sales, round(sum(profit), 2) as total_profit from Primeor
group by region
order by total_sales desc;

-- 4. Category-wise average profit
select category, round(avg(profit), 2) as avg_profit, round(sum(profit), 2) as total_profit from Primeor
group by category
order by avg_profit desc;

-- 5. Highest discount category
select category, round(avg(discount) * 100, 2) as avg_discount_pct, round(max(discount) * 100, 2) as max_discount_pct from Primeor
group by category
order by avg_discount_pct desc;

-- 6. Orders with negative profit
select order_id, order_date, customer_name, category, sub_category, round(sum(sales), 2) as order_sales, round(sum(profit), 2) as order_loss from Primeor
group by order_id, order_date, customer_name, category, sub_category
having sum(profit) < 0
order by order_loss asc;

-- 7. Monthly sales trend
select month(order_date) as month_num, datename(month, order_date) as order_month, round(sum(sales), 2) as total_sales, round(sum(profit), 2) as total_profit from Primeor
group by month(order_date), datename(month, order_date)
order by month_num;

-- 8. Market-wise revenue analysis
select market, count(distinct order_id) as total_orders, round(sum(sales), 2) as total_revenue, round(sum(profit), 2) as total_profit from Primeor
group by market
order by total_revenue desc;

-- 9. Top-performing sub-categories
select sub_category, category, sum(quantity) as units_sold, round(sum(sales), 2) as total_sales, round(sum(profit), 2) as total_profit from Primeor
group by sub_category, category
order by total_sales desc;

-- 10. Ship mode usage analysis
select ship_mode, count(distinct order_id) as total_orders, count(*) as line_items, round(sum(sales), 2) as total_sales from Primeor
group by ship_mode
order by total_orders desc;




/*
TASK 3: KEY SQL INSIGHTS
1. Highest Revenue Market: APAC generated the highest revenue at $3,581,785 
   ($436,927.18 profit across 5,436 orders), ahead of EU ($2,937,166).
2. Least Profitable Categories: Office Supplies had the lowest average 
   profit ($16.57/item), while Furniture had the lowest total profit 
   ($286,240.23) driven by the highest average discount rate (16.80%).
3. Most Used Shipping Mode: Standard Class was the most used shipping mode 
   with 15,151 orders (30,764 line items) and $7,574,395 in sales.
*/