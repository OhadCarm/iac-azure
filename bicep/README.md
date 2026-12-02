# bicep

A storage account written in **Bicep** (`main.bicep`) — Azure's DSL that compiles to ARM JSON.

Bicep is terser than ARM JSON and gives you:
- String interpolation: `'${project}bicep${uniqueString(resourceGroup().id)}'`
- Typed symbolic references: `storageAccount.name`, `storageAccount.id`, `storageAccount.properties.primaryEndpoints.blob` (no `reference()`/`resourceId()` strings).
- `@description` / `@allowed` decorators instead of a `metadata`/`allowedValues` block.

`az` compiles the `.bicep` to ARM automatically at deploy time (Bicep CLI required — `az bicep install`).

## Deploy

```
az deployment group create \
  --resource-group ohadca-test-group \
  --template-file bicep/main.bicep
```

To just see the compiled ARM JSON: `az bicep build --file bicep/main.bicep --stdout`.
