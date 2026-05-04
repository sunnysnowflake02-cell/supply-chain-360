## CADP YAML validation / repair

### Round 1 — validate
**Valid:** True
**Notes:** —


**Stopped:** validation passed.


---

# DataOS artifact validation (LLM)

**Overall:** NEEDS REVIEW

## Join graph
The join plan references approved tables, but the join from orders to geolocation is problematic as orders is not included in the semantic tables summary. All join columns exist on both sides, and the relationships are mostly same-schema, which is preferred.

## SQL / Lens YAML
The SQL references in the YAML are correctly formatted with load_sql(logical_name). However, ensure that all dimension types are validated against the rules; `geolocation` should have a string type for zip_code.

## Consumer data product YAML
The consumer data product YAML references the lens name consistently, but it does not sensibly list the source FQNs as `icebase.supply_chain.orders` is missing from the semantic tables summary.

## Issues
- Join plan includes a join from `icebase.supply_chain.orders`.`zip_code` to `icebase.supply_chain.geolocation`.`zip_code`, but `icebase.supply_chain.orders` is not listed in the semantic tables summary.

## Warnings
- The dimension types for `geolocation` table include only numbers, which is acceptable, but it lacks string types for zip_code. Consider adding a string type for zip_code to align with best practices.
