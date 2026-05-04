SELECT
  "order_id" AS order_id,
  "sku_id" AS sku_id,
  "category" AS category,
  "qty" AS qty,
  "price" AS price,
  "total_sale_value" AS total_sale_value
FROM icebase.supply_chain.order_items
