with raw as (
  select * from {{ source('raw', 'customers') }}
)

select
  customer_id,
  initcap(first_name) as first_name,
  initcap(last_name) as last_name,
  upper(country) as country
from raw
