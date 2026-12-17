select
    product_id,
    warehouse,
    current_stock,
    reorder_point,
    max_stock,
    cast(last_updated as date) as last_updated,
    supplier_id

from {{ source('raw', 'inventory') }}
