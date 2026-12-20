# if-in-name

A simple (non-nested) ARM template whose resource **name** uses the **`if()`**
function — for verifying an `if` resolver.

`if(condition, trueValue, falseValue)` returns one of two values depending on a
boolean. Here it chooses a segment of a user-assigned managed identity's name:

```
name = concat('ifFunction-',
              if(parameters('isProduction'), 'prod', 'dev'),   <- the if()
              '-',
              uniqueString(resourceGroup().id))
```

The resolved name always starts with the literal **`ifFunction`**, so it is easy
to find. A managed identity is used (instead of a storage account) because its
name has no 24-char / lowercase limit, so the full `ifFunction` literal fits and
stays readable.

## Deployed (both branches)
The same template was deployed twice to show each `if()` branch:

| `isProduction` | if() result | resolved name |
|---|---|---|
| `true` (default) | `prod` | `ifFunction-prod-<uniqueString>` |
| `false` | `dev` | `ifFunction-dev-<uniqueString>` |

A correct `if` + `uniqueString` resolution reproduces each deployed name exactly.

## Deploy
```
# true branch (prod)
az deployment group create -g ohadca-test-group --template-file if-in-name/azuredeploy.json

# false branch (dev)
az deployment group create -g ohadca-test-group --template-file if-in-name/azuredeploy.json \
  --parameters isProduction=false
```
