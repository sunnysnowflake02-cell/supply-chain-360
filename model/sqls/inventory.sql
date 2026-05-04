SELECT
  "sku_name" AS sku_name,
  "sku_id" AS sku_id,
  "warehouse_id" AS warehouse_id,
  "quantity_in_stock" AS quantity_in_stock,
  "warehouse_zip_code" AS warehouse_zip_code,
  "reorder_qty" AS reorder_qty,
  "supplier_name" AS supplier_name,
  "supplier_id" AS supplier_id
FROM icebase.supply_chain.inventory
