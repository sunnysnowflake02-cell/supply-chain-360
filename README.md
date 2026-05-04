# Generated lens: supply-chain-360

## Description
supply-chain-360

This lens integrates data from various tables related to supply chain management, including inventory, orders, shipments, and warehouse performance, to provide a comprehensive view of the supply chain.

**Join graph (approved tables):**
- `icebase.supply_chain.shipments`.`order_id` → `icebase.supply_chain.order_items`.`order_id` (many_to_one). Join shipments to order items to track which items are included in each shipment.
- `icebase.supply_chain.order_items`.`sku_id` → `icebase.supply_chain.inventory`.`sku_id` (many_to_one). Link order items to inventory to check stock levels for each SKU.
- `icebase.supply_chain.warehouses`.`warehouse_id` → `icebase.supply_chain.inventory`.`warehouse_id` (one_to_many). Connect warehouses to inventory to analyze stock levels by warehouse.
- `icebase.supply_chain.warehouses`.`warehouse_id` → `icebase.supply_chain.warehouses_ranking`.`warehouse_id` (one_to_one). Join warehouses to their ranking to assess performance metrics.
- `icebase.supply_chain.orders`.`zip_code` → `icebase.supply_chain.geolocation`.`zip_code` (one_to_one). Link orders to geolocation data to analyze delivery locations.

## Source references

- `icebase.supply_chain.geolocation`: https://known-racer.mydataos.com/workbench
- `icebase.supply_chain.inventory`: https://known-racer.mydataos.com/workbench
- `icebase.supply_chain.order_items`: https://known-racer.mydataos.com/workbench
- `icebase.supply_chain.orders`: https://known-racer.mydataos.com/workbench
- `icebase.supply_chain.shipments`: https://known-racer.mydataos.com/workbench
- `icebase.supply_chain.warehouses`: https://known-racer.mydataos.com/workbench
- `icebase.supply_chain.warehouses_ranking`: https://known-racer.mydataos.com/workbench

## Layout
- `deployment.yaml` — edit `repo.url` and `lensBaseDir` before applying.
- `model/tables/*.yaml` — Lens table definitions.
- `model/sqls/*.sql` — physical SQL; verify `FROM` for your engine.
- `model/user_groups.yaml` — masking group for `meta.secure` dimensions.
- `data-products/*-cadp.yaml` — consumer-aligned data product (v1beta, inputs + ports).
- `data-products/*-cadp-scanner.yaml` — Metis scanner workflow (filter includes CADP name).
- `DATAOS_VALIDATION.md` — LLM cross-check of joins, SQL/YAML, and DP manifest (if OpenAI configured).
