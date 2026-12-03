# nested-resources

**Child (nested) resources** — a storage account with its `blobServices` and two `containers` declared **inside the parent resource's `resources` array**.

```
Microsoft.Storage/storageAccounts            ohadcanest<hash>
└─ blobServices                              default
   ├─ containers                             app-data
   └─ containers                             logs
```

## Not to be confused with…

| Term | What it is | Resource type involved |
|---|---|---|
| **Nested deployment** (`nested-template/`) | a template that deploys another template | `Microsoft.Resources/deployments` |
| **Nested resources** (this folder) | child resources declared inside the parent | the real types (`…/blobServices/containers`) |

## How the nested-child syntax works

Inside the parent's `resources` array, each child uses the **relative** type and the **short** name:
- `blobServices` child → `"type": "blobServices"`, `"name": "default"` (not the full `Microsoft.Storage/storageAccounts/blobServices` / `account/default`).
- `containers` child → `"type": "containers"`, `"name": "app-data"`.
- Each child still needs its own `apiVersion`.
- **Each child needs an explicit `dependsOn` on its parent.** Nesting alone is *not* enough: `what-if` passed without it, but the real deploy failed with *"doesn't depend on parent resource … add dependency explicitly using the 'dependsOn' syntax."* So `blobServices/default` depends on the storage account, and each container depends on `blobServices/default` (via `resourceId`).

The **effective** full names/types are assembled by ARM — e.g. the container becomes `…/storageAccounts/ohadcanest<hash>/blobServices/default/containers/app-data` of type `Microsoft.Storage/storageAccounts/blobServices/containers`.

> Equivalent flat form: declare the container as a top-level resource with `"type": "Microsoft.Storage/storageAccounts/blobServices/containers"` and `"name": "<account>/default/app-data"` plus an explicit `dependsOn`. Same result; different shape in the JSON.

## Deploy

```
az deployment group create \
  --resource-group ohadca-test-group \
  --template-file nested-resources/azuredeploy.json
```
