# flat-child-resources

**Flat child resources** — the same storage-account → container hierarchy as `nested-resources/`, but the children are declared as **separate top-level resources** instead of nested inside the parent.

```
Microsoft.Storage/storageAccounts                              ohadcaflat<hash>
Microsoft.Storage/storageAccounts/blobServices/containers      <account>/default/app-data
Microsoft.Storage/storageAccounts/blobServices/containers      <account>/default/logs
```

## How the flat form differs from the nested form

| | Nested (`nested-resources/`) | Flat (this folder) |
|---|---|---|
| Where the child lives | inside the parent's `resources` array | its own top-level entry |
| Child `type` | relative segment (`containers`) | full path (`Microsoft.Storage/storageAccounts/blobServices/containers`) |
| Child `name` | short (`app-data`) | full path (`<account>/default/app-data`) |
| `dependsOn` | required (on the immediate parent) | required (here, directly on the storage account) |

Both produce the **identical** resources in Azure. The container depends directly on the storage account — the `default` blob service is created automatically with every storage account, so it doesn't need its own entry.

## Deploy

```
az deployment group create \
  --resource-group ohadca-test-group \
  --template-file flat-child-resources/azuredeploy.json
```
