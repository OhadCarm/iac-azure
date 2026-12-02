# arm-v2

A storage account using **ARM template language version 2.0** (`"languageVersion": "2.0"`).

What's different from classic ARM JSON:

| Classic ARM | Language version 2.0 |
|---|---|
| `"resources": [ { … } ]` (array) | `"resources": { "storageAccount": { … } }` (**object, keyed by symbolic name**) |
| no user-defined types | `"definitions"` block + `"$ref": "#/definitions/…"` on parameters |
| `reference('<name-string>')` | `reference('<symbolicName>')` — the object key |

This template:
- Declares a user-defined type `environmentType` in `definitions` and uses it on the `environment` parameter via `$ref`.
- Puts the storage account under the symbolic name `storageAccount` in the `resources` object.
- Outputs a runtime value with `reference('storageAccount').primaryEndpoints.blob` (symbolic reference).

## Deploy

```
az deployment group create \
  --resource-group ohadca-test-group \
  --template-file arm-v2/azuredeploy.json
```
