with 

source as (

    select * from {{ source('stripe', 'payment') }}

),

renamed as (

    select
        id as payment_id,
        orderid,
        paymentmethod,
        status as payment_status,
        amount,
        created,
        _batched_at

    from source

)

select * from renamed

