with orders as (
    
    select * from {{ ref('stg_jaffle_shop__orders') }}

),

payment as (

    select * from {{ ref('stg_stripe__payments') }}

),

order_payments as (
    select
        orderid,
        sum(case when payment_status = 'success' then amount end) as amount

    from payment
    group by 1
),

final as (

    select
        orders.order_id,
        orders.customer_id,
        orders.order_date,
        coalesce(order_payments.amount, 0) as amount

    from orders
    left join order_payments 
        on orders.order_id = order_payments.orderid
)

select * from final