# copyindex-simple / copyindex-offset

Two simple (non-nested) ARM templates whose storage-account **name** uses the
**`copyIndex()`** function inside a `copy` loop — for verifying a `copyIndex` resolver.

Each template declares a single storage-account resource with a `copy` block
(`count: 3`), so ARM expands it into 3 accounts whose names differ only by the
loop index.

| Template | name expression | deployed names (index suffix) |
|---|---|---|
| `copyindex-simple/azuredeploy.json` | `[concat('cpidx', uniqueString(resourceGroup().id), copyIndex())]` | `...0`, `...1`, `...2` (zero-based) |
| `copyindex-offset/azuredeploy.json` | `[concat('cpoff', uniqueString(resourceGroup().id), copyIndex(10))]` | `...10`, `...11`, `...12` (offset 10) |

`copyIndex()` returns the current iteration (0-based); `copyIndex(10)` adds an
offset, so the first iteration is `10`. The `uniqueString(resourceGroup().id)`
segment keeps the globally-required storage name unique; a correct
`copyIndex` + `uniqueString` resolution reproduces each deployed name exactly.

## Deploy
```
az deployment group create -g ohadca-test-group --template-file copyindex-simple/azuredeploy.json
az deployment group create -g ohadca-test-group --template-file copyindex-offset/azuredeploy.json
```
