with source as (
    select *
    from {{ source('ecomm', 'orders') }}
),

renamed as (
    select
        *,
        id as order_id,
        created_at as ordered_at,
        status as order_status
    from source
),

store_names as (
    select
        *
    from
        renamed
    join
        {{ ref("stores") }} as stores using (store_id)
),

normalize_order_status as (
    select
        *
    from store_names join {{ ref("order_statuses") }} using (order_status)
),

final as (
    select *
    from normalize_order_status
)

select *
from final
