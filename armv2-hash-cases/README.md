# armv2-hash-cases

Combination templates for testing an ARM **templateHash** algorithm across language versions, nesting, scope, and depth. Each was deployed; Azure's `templateHash` for every parent and nested child is listed below, and the full `deployment.json` + exported `template.json` for each live in `../deployments and exportTempaltes/`.

## The cases (source files here)

| File | Parent | Child(ren) | Scope | Depth |
|---|---|---|---|---|
| `v2parent-v1child.json` | v2 | v1 | inner | 2 |
| `v1parent-v2child.json` | v1 | v2 | inner | 2 |
| `pure-v2-deep3.json` | v2 | v2 → v2 | inner | 3 |
| `mixed-deep3.json` | v2 | v1 → v2 | inner | 3 |
| `v1-outer-scope.json` | v1 | v1 | **outer** | 2 |

## templateHash values (ground truth from Azure)

| Deployment | templateHash (uint64) | template |
|---|---|---|
| `hc-v2parent-v1child` | `15100912854905760211` | v2 parent |
| `hc-v2parent-v1child-inner` | `17582237165365408806` | **v1 leaf** |
| `hc-v1parent-v2child` | `15481487396166078047` | v1 parent |
| `hc-v1parent-v2child-inner` | `13862369860450035700` | **v2 leaf** |
| `hc-pure-v2-deep3` | `5679090948722615947` | v2 parent |
| `hc-pure-v2-deep3-level1` | `7643357209241299733` | v2 middle |
| `hc-pure-v2-deep3-level2` | `13862369860450035700` | **v2 leaf** |
| `hc-mixed-deep3` | `15058204422868192386` | v2 parent |
| `hc-mixed-deep3-level1-v1` | `16925470808765842384` | v1 middle |
| `hc-mixed-deep3-level2-v2` | `13862369860450035700` | **v2 leaf** |
| `hc-v1-outer` | `5050361880219358943` | v1 parent (outer) |
| `hc-v1-outer-child` | `2451002224463516961` | v1 child (outer, no params) |

## Findings worth encoding as test assertions

1. **languageVersion 2.0 does NOT support outer scope.** Deploying a v2 template with `expressionEvaluationOptions.scope = outer` fails: *"Template language version '2.0' does not support 'Outer' expression evaluation."* So any outer-scope template is necessarily v1 — your v2 path never needs to handle outer.
2. **Hash is content-only.** The identical **v2 leaf** template hashes to `13862369860450035700` in three different parents (and matches `arm-v2-nested-storage`). The identical **v1 leaf** hashes to `17582237165365408806` (matches `prod-deep-nesting`'s `level-2`). Same template bytes (after normalization) → same hash, regardless of nesting context or parameter values.
3. **v1 and v2 forms of "the same" resource hash differently** — the v1 leaf (`array` resources) and v2 leaf (`object` resources + `languageVersion`) are different content, hence different hashes (`17582…` vs `13862…`). Your normalizer must treat the two shapes distinctly.
