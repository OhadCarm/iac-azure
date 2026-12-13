# tolower-simple

A simple (non-nested) storage account whose name uses **`toLower`** — for verifying a `toLower` resolver implementation.

- Name expression: `[toLower(concat('toLowerImp', parameters('nameSuffix')))]`
- With the default `nameSuffix = "Dev01"`, this resolves to **`tolowerimpdev01`** (the uppercase `toLowerImp` + `Dev01` lowercased).
- Functions used: `toLower`, `concat`, `parameters` only — no nesting, no `uniqueString`, so the name is fully statically resolvable.

## Deploy

```
az deployment group create -g ohadca-test-group --template-file tolower-simple/azuredeploy.json
```
