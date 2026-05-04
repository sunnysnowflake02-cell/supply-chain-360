SELECT
  "warehouse_id" AS warehouse_id,
  "district" AS district,
  "zip_code" AS zip_code,
  "wh_orders_lw" AS wh_orders_lw,
  "wh_orders_lq" AS wh_orders_lq,
  "wh_orders_ly" AS wh_orders_ly,
  "wh_orders_avg_daily" AS wh_orders_avg_daily,
  "wh_orders_l24" AS wh_orders_l24,
  "updated_on" AS updated_on
FROM icebase.supply_chain.warehouses
