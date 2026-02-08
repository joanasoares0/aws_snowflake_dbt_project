{{
  config(
    materialized = 'incremental'
    )
}}

-- Load the raw data from the source layer into the bronze layer. 
-- This is a simple pass-through model that allows us to keep a copy of the raw data in our warehouse for auditing and troubleshooting purposes. 
-- We will use this data as the source for our silver transformations.

select *
from {{ source('staging', 'listings') }}

{% if is_incremental() %}
where CREATED_AT > (
    select coalesce(max(CREATED_AT), '1900-01-01')
    from {{ this }}
)
{% endif %}
