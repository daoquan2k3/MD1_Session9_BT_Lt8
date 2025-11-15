create table ss9_lt8.orders (
    order_id serial primary key ,
    customer_id int references ss9_lt8.customers(customer_id),
    total_amount numeric
);

create table ss9_lt8.customers (
    customer_id serial primary key ,
    name varchar(50),
    total_spent numeric
);


create or replace procedure ss9_lt8.add_order_and_update_customer (
    p_customer_id int,
    p_amount numeric
) language plpgsql
as $$
begin
    select customer_id
    from ss9_lt8.customers
    where customer_id = p_customer_id;

    if not found then
        raise exception 'Khách hàng customer_id % không tồn tại', p_customer_id;
    end if;

    insert into ss9_lt8.orders(customer_id, total_amount) VALUES
    (p_customer_id, p_amount);

    update ss9_lt8.customers
    set total_spent = p_amount + total_spent
    where customer_id = p_customer_id;
    commit ;
exception
    when others then
        rollback ;
end;
$$;