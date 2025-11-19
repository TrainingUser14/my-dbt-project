select
  customer_id,
  concat(first_name, ' ', last_name) as full_name,
  country
from {{ ref('stg_customers') }}
where country is not null
