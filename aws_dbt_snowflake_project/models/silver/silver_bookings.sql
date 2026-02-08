{{
  config(
    materialized = 'incremental',
    unique_key = 'booking_id'
    )
}}

select 
    --identifiers
    booking_id,
    listing_id,
    -- dates
    booking_date,
    created_at,
    -- descriptors 
    booking_status,
    -- metrics
    {{multiply('nights_booked', 'booking_amount', 2) }} as total_amount,
    cleaning_fee,
    service_fee
    
from 
    {{ ref('bronze_bookings') }}
