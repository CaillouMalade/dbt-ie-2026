select
    review_id,
    customer_id,
    product_id,
    order_id,
    rating,
    review_title,
    review_text,
    cast(review_date as date) as review_date,
    is_verified_purchase,
    helpful_votes

from {{ source('raw', 'reviews') }}
