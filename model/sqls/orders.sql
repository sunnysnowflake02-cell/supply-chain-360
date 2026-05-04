SELECT
  "order_id" AS order_id,
  "order_creation_date" AS order_creation_date,
  "customer_id" AS customer_id,
  "delivery_address" AS delivery_address,
  "zip_code" AS zip_code,
  "delivery_date_chosen" AS delivery_date_chosen
FROM icebase.supply_chain.orders
