# Data dictionary

| Variable | Definition |
|---|---|
| time | Recorded follow-up in months to death or right censoring. Time origin is undocumented in the supplied file. |
| status | 1 = died, 0 = censored, per the SPSS labels. Cause of death is undocumented. |
| ln_yesno | 0 = no positive axillary lymph node, 1 = at least one. |
| age | Age in years. |
| pathsize | Pathological tumour size in centimetres. Blank means missing. |
| node | Derived node-negative/node-positive factor for grouping, with node-negative as reference. |
| age10 | Derived as (age − 55)/10. Hazard ratios for this term compare a 10-year age difference. |

The private importer selects five input columns and excludes the source ID and unused variables. The public sample contains invented records with the same analysis columns.
