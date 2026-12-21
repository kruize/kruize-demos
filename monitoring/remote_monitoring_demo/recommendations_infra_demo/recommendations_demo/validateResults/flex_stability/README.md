# Flex / Stability validation fixtures

These input CSVs exercise `term_settings` / `model_settings` on createExperiment:

| File | terms | models | Expected reco shape |
|------|-------|--------|---------------------|
| `flex_only.csv` | flex | _(none)_ | `flex_term` + `stability` (auto-pair) |
| `stability_only.csv` | _(none)_ | stability | same (auto-pair injects flex) |
| `flex_and_stability_explicit.csv` | flex | stability | same, explicit pairing |
| `mixed_flex_short.csv` | flex,short | _(none)_ | both terms; **no** stability; short keeps cost/performance |

Golden recommendation CSVs live in `../recommendations/` named after `k8_object_name`
(e.g. `advisor-frontend-flex-only.csv`). Header scaffolds are checked in; **regenerate
numeric rows** against a Kruize image that includes flex/stability support:

```bash
./recommendations_demo.sh -c minikube -o <kruize-image-with-flex-stability> --validate
# Then copy experimentMetrics_sorted.csv for each flex fixture experiment into
# validateResults/recommendations/<k8_object_name>.csv
```

Boxplot goldens are optional for these fixtures (skipped when missing).
