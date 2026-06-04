-- select customer_id, customer_name from (

select
c.customer_id, c.customer_name
from customers c join orders o
on c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING Count (CASE when product_name = 'A' Then 1 END) >0
   AND Count (CASE when product_name = 'B' Then 1 END) >0
   AND Count (CASE when product_name = 'C' Then 1 END) = 0
   order by c.customer_name

