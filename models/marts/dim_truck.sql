select
    {{ dbt_utils.generate_surrogate_key(['truck_id']) }} as truck_key,
    truck_id,
    primary_city,
    region,
    country,
    franchise_flag,
    ev_flag,
    truck_opening_date
from {{ ref('stg_trucks') }}
