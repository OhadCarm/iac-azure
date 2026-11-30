# lowercase-type

Resources whose `type` field is written in **all lowercase** — a case-insensitivity edge case for ARM type matching.

| Resource `type` (as written) | Canonical form |
|---|---|
| `microsoft.storage/storageaccounts` | `Microsoft.Storage/storageAccounts` |
| `microsoft.managedidentity/userassignedidentities` | `Microsoft.ManagedIdentity/userAssignedIdentities` |

ARM resource **types are case-insensitive**, so these deploy identically to the PascalCase versions. Anything parsing ARM templates (e.g. a resource-type matcher or name-function tracker) should normalize case before comparing type strings.

All storage settings are policy-compliant (`Standard_LRS`, public network access disabled, TLS 1.2).

## Deploy

```
az deployment group create \
  --resource-group ohadca-test-group \
  --template-file lowercase-type/azuredeploy.json
```
