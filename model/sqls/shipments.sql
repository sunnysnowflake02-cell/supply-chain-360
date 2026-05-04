SELECT
  "order_id" AS order_id,
  "shipping_partner" AS shipping_partner,
  "warehouse_id" AS warehouse_id,
  "interim_units_delivered" AS interim_units_delivered,
  "delivered_date" AS delivered_date,
  "status" AS status,
  "units_pending" AS units_pending,
  "expected_delivery_date" AS expected_delivery_date,
  "order_fulfillment_date" AS order_fulfillment_date,
  "on_time_delivery" AS on_time_delivery,
  "zip_code" AS zip_code
FROM icebase.supply_chain.shipments
