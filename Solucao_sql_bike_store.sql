select a.* from customers a
where not exists (select 1 from orders b
                  where b.customer_id = a.customer_id);
                  
select a.* from products a
where not exists (select 1 from order_items b
                  where b.prodct_id = a.product_id);
                  
select a.* from products a,stocks b
where a.product_id = b.product_id
and b.quantity = 0;

select e.store_name loja,a.brand_name marca, sum(c.quantity) quantidade
from brands a       
    ,products b
    ,order_items c
    ,orders d
    ,stores e
where a.brand_id = b.brand_id
and b.product_id = c.product_id
and c.order_id = d.order_id
and d.store_id = e.store_id 
group by e.store_name,a.brand_name;

select a.* from staffs a
where not exists (select 1 from order b
                  where b.staff_id = a.staff_id);
                             
                  
                  
