select
    c_custkey    as customer_id,
    c_name       as customer_name,
    c_nationkey  as nation_id,
    c_mktsegment as market_segment
from {{ source('tpch', 'customer') }}
