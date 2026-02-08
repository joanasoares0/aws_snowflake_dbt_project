{{
  config(
    materialized = 'incremental',
    unique_key = 'listing_id'
    )
}}

select 
    --identifiers
    listing_id,
    host_id,
    --descriptors
    property_type,
    room_type,
    city,
    country,
    accommodates,
    price_per_night,
    bedrooms,
    bathrooms,
    {{ tag( 'cast(price_per_night as int)' ) }} as price_per_night_tag,
    --dates
    created_at
    
from 
    {{ ref('bronze_listings') }}
