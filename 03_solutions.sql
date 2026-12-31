-- ========== LEVEL 1: SELECT, WHERE, ORDER BY ==========

-- 1. List active products with unit_price above 5000. Show name and unit_price, most expensive first.
--    Check: 8 rows. First row: Café en grains 1kg x10 | 14500.00

select p.name,p.unit_price 
from products p
where p.is_active = 1and  p.unit_price>5000
order by p.unit_price desc;



-- 2. List the customers that have no phone number. Show id and name, ordered by id.
--    Check: 67 rows. First row: 4 | Superette La Source 4

select c.id,c.name
from customers c
where c.phone is  NULL
order by c.id





-- 3. Show the 10 most recent orders (id, order_date, status). For the same date, highest id first.
--    Check: 10 rows. First row: 20000 | 2025-12-31 | pending

select top 10 o.id,o.order_date,o.status
from orders o 
order by o.order_date desc,o.id desc; 


-- 4. Find all products whose name contains "huile", in upper or lower case. Show id and name, ordered by id.
--    Check: 5 rows. First row: 6 | Huile de tournesol 5L x4

select p.id,p.name
from products p
where p.name  like '%huile%'
order by p.id; 

-- 5. List the names of the wilayas where we have at least one customer, without duplicates, in alphabetical order.
--    Check: 13 rows. First row: Alger


select distinct  w.name 
from wilayas w 
inner join customers c on c.wilaya_id = w.id
order by w.name; 

-- 6. List the cancelled orders of March 2025 (id, customer_id, order_date), ordered by id.
--    Check: 62 rows. First row: 10872 | 208 | 2025-03-01

select o.id,o.customer_id,o.order_date from orders o 
where o.status = 'cancelled'
  and o.order_date >= '2025-03-01'
  and o.order_date <  '2025-04-01'
order by o.id



-- ========== LEVEL 2: GROUP BY, HAVING ==========

-- 7. Count the orders for each status, biggest count first.
--    Check: 4 rows. First row: delivered | 17265


select o.status, count(o.status) as count
from orders o 
group by o.status 
order by count desc


-- 8. For each category that has products, show its name, the number of products, and the min, max and average unit_price (2 decimals). Order by category name.
--    Check: 10 rows. First row: Biscuits | 5 | 940.00 | 1350.00 | 1122.00


select c.name , count(p.id) as products,MIN(p.unit_price) as minUnitPrice,MAX(p.unit_price) as maxUnitPrice,
CAST(AVG(p.unit_price)as decimal(18,2)) as averageUnitPrice from categories c
inner join products p on p.category_id = c.id
group by c.name 
order by c.name;  



-- 9. Which wilayas have more than 40 customers? Show name and count, biggest first.
--    Check: 4 rows. First row: Alger | 85

select w.name,Count(c.id) as count  from wilayas w
inner join customers c on c.wilaya_id = w.id
group by w.name 
having Count(c.id)>40
order by count desc


-- 10. Count the orders per month in 2025. Show the first day of the month and the count.
--    Check: 12 rows. First row: 2025-01-01 | 823

select  DatefromParts(Year(order_date),Month(order_date),1) as orderDate ,count(o.id) as count from orders o 
where o.order_date >= '2025-01-01' and o.order_date < '2026-01-01'
group by DatefromParts(Year(order_date),Month(order_date),1)
order by orderDate asc




-- 11. Show the 10 products with the best margin %, where margin = (unit_price - cost_price) / unit_price * 100, rounded to 1 decimal. Break ties by id.
--    Check: 10 rows. First row: 36 | Soda orange 2L x6 | 32.0


select top 10 p.id,p.name,CAST((p.unit_price - p.cost_price) / p.unit_price * 100 as decimal (18,1)) as marge from products p
order by marge desc,p.id 


-- 12. For each customer type, show three columns: total customers, customers with a phone, customers without a phone. Use one query. Order by type.
--    Check: 4 rows. First row: cafe | 65 | 51 | 14


select c.type as Type,
count(*) as totalCustomers,
count(c.phone) as customersWithPhone,
sum(case when c.phone is null then 1 else 0 end) as customerWithoutPhone
from customers c 
group by c.type


-- ========== LEVEL 3: JOINS ==========
-- From here, the value of an order line is:
--   quantity * unit_price * (1 - discount_pct / 100.0)
-- and "revenue" means the value of DELIVERED orders only.
-- Careful: discount_pct / 100 (without .0) is integer division and gives 0.

-- 13. List the orders of 2025-05-10 with order id, customer name, sales rep name and status, ordered by order id.
--    Check: 22 rows. First row: 12739 | Superette Le Marché 205 | Sara Ziani | delivered

select o.id, c.name,e.full_name,o.status 
from orders o
inner join customers c on c.id = o.customer_id
inner join employees e on e.id = o.employee_id
where o.order_date = '2025-05-10' 
order by o.id 


 
 
-- 14. List the customers that never placed an order (id, name), ordered by id.
--    Check: 50 rows. First row: 451 | Grossiste La Source 451

select c.id as customerId, c.name as CustomerName
from orders o
right join customers c on c.id = o.customer_id
where o.id is NULL
order by c.id 


-- 15. List the products that were never sold (id, name), ordered by id. Use NOT EXISTS.
--    Check: 3 rows. First row: 11 | Sucre roux 1kg x10


select p.id as productId, p.name as productName
from products p
where NOT exists (select 1 from order_items i where p.id = i.product_id )
order by p.id 


-- 16. Show every employee with the name of their manager. The director has no manager but must appear. Order by employee id.
--    Check: 33 rows. First row: 1 | Nadia Belkacem | NULL


select e.id,e.full_name as EmployeeName, m.full_name as ManagerName from employees e
left join employees m on e.manager_id = m.id
order by e.id

-- 17. Show the revenue per wilaya (2 decimals), biggest first.
--    Check: 13 rows. First row: Alger | 154995055.62

-- quantity * unit_price * (1 - discount_pct / 100.0)

select w.name,SUM(CAST((i.quantity * i.unit_price *(1-i.discount_pct/100.0)) as decimal(18,2))) as revenue from orders o
inner join customers c on c.id = o.customer_id
inner join wilayas w on w.id = c.wilaya_id
inner join order_items i on i.order_id = o.id
where o.status='DELIVERED'
group by w.name
order by revenue desc



-- 18. Show the top 10 customers by revenue in 2025: id, name, number of orders, revenue.
--    Check: 10 rows. First row: 1 | Superette Le Marché 1 | 224 | 11393769.00

--   quantity * unit_price * (1 - discount_pct / 100.0)
-- and "revenue" means the value of DELIVERED orders only.
-- Careful: discount_pct / 100 (without .0) is integer division and gives 0.


select top 10 
c.id,
c.name,
count(distinct o.id) as numberofOrders,
SUM(CAST((i.quantity * i.unit_price *(1-i.discount_pct/100.0)) as decimal(18,2))) as revenue
from customers c
inner join orders o on c.id = o.customer_id 
inner join order_items i on i.order_id = o.id
where o.status='DELIVERED' and o.order_date >= '2025-01-01' and o.order_date < '2026-01-01'
group by c.id, c.name
order by revenue desc


-- 19. For every sales rep, show the number of orders in December 2025. Reps with 0 orders must appear. Lowest count first, then by id.
--    Check: 28 rows. First row: 31 | Amine Haddad | 0


select 
e.id as sellerId , e.full_name as sellerName
,count(o.id) as numberOfOrders
from employees e left join orders o on o.employee_id =e.id 
                                         and o.order_date >= '2025-01-01' 
                                         and o.order_date < '2026-01-01' 
where e.role = 'sales_rep' 
                            
group by e.id, e.full_name
order by numberOfOrders,e.id asc


-- 20. List the active products whose total stock in all warehouses is below 200 (id, name, total), lowest first, then by id.
--    Check: 8 rows. First row: 14 | Gaufrettes noisette x36 | 1

select distinct p.id,p.name,SUM(s.quantity) as total from products p 
left join stock s on p.id = s.product_id
                      and p.is_active = 1                      
group by p.id,p.name
having SUM(s.quantity)<200
order by total, p.id; 



-- ========== LEVEL 4: SUBQUERIES AND CTEs ==========

-- 21. List the products that cost more than the average unit_price of their own category (id, name, unit_price), ordered by id.
--    Check: 22 rows. First row: 1 | Spaghetti 500g x20 | 1500.00


with categoryAverage  as
(
    select c.id,c.name,AVG(p.unit_price)as avr 
        from products p inner join categories c on c.id = p.category_id
                     group by c.id,c.name

)
select p.id,p.name,p.unit_price 
from products p inner join categoryAverage r on p.category_id = r.id
where p.unit_price> avr
order by p.id 




-- 22. Find the customers who ordered before, but whose last order is older than 2025-07-01. Show id, name and last order date, oldest first, then by id.
--    Check: 33 rows. First row: 261 | Superette El Nour 261 | 2024-09-01


select c.id as customerId, c.name ,Max(o.order_date) as lastOrder
from customers c
inner join orders o on o.customer_id = c.id    
group by c.id,c.name
having max(o.order_date) < '2025-07-01'
order by lastOrder,c.id desc




-- 23. Show the 10 customers who owe us the most: value of delivered orders minus payments received (id, name, balance). Round each order total to 2 decimals first.
--    Check: 10 rows. First row: 10 | Grossiste El Baraka 10 | 2982057.72


WITH orderTotals as

(
    select  i.order_id,o.customer_id as customerId,
    SUM(CAST((i.quantity * i.unit_price *(1-i.discount_pct/100.0)) as decimal(18,2))) as total
    from orders o 
    inner join order_items i on i.order_id = o.id
    where o.status ='DELIVERED'
    group by order_id,o.customer_id

),
Paid as 
(
    select p.order_id,SUM(p.amount) as paid from payments p 
    group by order_id

)
select top 10 

c.id,c.name,  sum(t.total - coalesce(p.paid, 0)) as balance
from customers c
inner join orderTotals t on t.customerId = c.id 
left join Paid p on p.order_id = t.order_id
group by c.id,c.name 
order by balance desc;





