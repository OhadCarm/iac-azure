# arm-v2-multi

A **non-nested** ARM language-version 2.0 template with multiple resources, showing the v2 symbolic-name model end to end.

Resources (keyed by **symbolic name** in the `resources` object):
- `identity` — user-assigned managed identity
- `storageAccount` — storage account that uses `identity`; `dependsOn: ["identity"]`
- `container` — blob container; `dependsOn: ["storageAccount"]`

## v2 features demonstrated

- `resources` is an **object** keyed by symbolic name (not an array).
- **`dependsOn` uses symbolic names** (`"identity"`, `"storageAccount"`) — not `resourceId(...)` strings as in classic ARM.
- Outputs use **`reference('<symbolicName>')`** (`reference('identity').principalId`, `reference('storageAccount').primaryEndpoints.blob`).
- A user-defined type in `definitions` (`environmentType`) applied to a parameter via `$ref`.

## Deploy

```
az deployment group create -g ohadca-test-group --template-file arm-v2-multi/azuredeploy.json
```
