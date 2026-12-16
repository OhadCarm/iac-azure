# copyindex-length

A simple (non-nested) ARM template that combines the **`length()`** and
**`copyIndex()`** functions — for verifying a resolver that must evaluate both.

`length()` is used **twice**:
1. in the `copy` block `count` — `[length(variables('zones'))]` drives how many
   accounts are created (3, the size of the `zones` array);
2. inside the storage-account **name**, right after the literal `length`, so the
   resolved name starts with `length<result>` and is easy to find.

```
count = length(zones)                          -> 3
name  = concat('length',
               length(zones),                   -> 3
               uniqueString(rg.id),             -> hbmy3uyk7pvea in ohadca-test-group
               copyIndex())                     -> 0,1,2
```

With `zones = ["alpha","bravo","charlie"]` (length 3), the three deployed
accounts are:

| copyIndex() | length(zones) | name |
|---|---|---|
| 0 | 3 | `length3<uniqueString>0` |
| 1 | 3 | `length3<uniqueString>1` |
| 2 | 3 | `length3<uniqueString>2` |

In `ohadca-test-group` these are `length3hbmy3uyk7pvea0`, `length3hbmy3uyk7pvea1`
and `length3hbmy3uyk7pvea2` (21 characters). There is no `test` prefix because
storage account names are limited to 24 lowercase letters and digits. A correct
`length` + `copyIndex` + `uniqueString` resolution reproduces each name exactly.

## Deploy
```
az deployment group create -g ohadca-test-group --template-file copyindex-length/azuredeploy.json
```
