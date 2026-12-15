# copyindex-length

A simple (non-nested) ARM template that combines the **`length()`** and
**`copyIndex()`** functions — for verifying a resolver that must evaluate both.

`length()` is used **twice**:
1. in the `copy` block `count` — `[length(variables('zones'))]` drives how many
   accounts are created (3, the size of the `zones` array);
2. inside the storage-account **name**, alongside `copyIndex()`.

```
count = length(zones)                         -> 3
name  = concat('cl', uniqueString(rg.id),
               copyIndex(),                    -> 0,1,2
               length(zones))                  -> 3
```

With `zones = ["alpha","bravo","charlie"]` (length 3), the three deployed
accounts are:

| copyIndex() | length(zones) | name suffix |
|---|---|---|
| 0 | 3 | `03` |
| 1 | 3 | `13` |
| 2 | 3 | `23` |

i.e. `cl<uniqueString>03`, `cl<uniqueString>13`, `cl<uniqueString>23`. A correct
`length` + `copyIndex` + `uniqueString` resolution reproduces each name exactly.

## Deploy
```
az deployment group create -g ohadca-test-group --template-file copyindex-length/azuredeploy.json
```
