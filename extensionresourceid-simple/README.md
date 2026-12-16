# extensionresourceid-simple

A simple ARM template that exercises the **`extensionResourceId()`** function.

`extensionResourceId(scopeResourceId, extensionType, extensionName)` computes the
resource ID of an **extension resource** — a resource applied *on top of* another
resource. Role assignments are the canonical extension resource, so this template
deploys two **role assignments scoped to a storage account** and references them
with `extensionResourceId`.

## Resources
1. **Storage account** `extrbac<uniqueString>` (policy-compliant: `TLS1_2`,
   `publicNetworkAccess: Disabled`).
2. **Role assignment** — built-in **Reader** on the storage account, granted to
   `principalId`.
3. **Role assignment** — built-in **Storage Blob Data Reader** on the storage
   account, granted to `principalId`.

## Where `extensionResourceId` is used
- **Inside the storage-account resource** (`tags`): two tags
  (`readerRoleAssignmentId`, `blobReaderRoleAssignmentId`) store each role
  assignment's full ID, each computed with
  `extensionResourceId(<storageAccountId>, 'Microsoft.Authorization/roleAssignments', <name>)`.
- **In both outputs**: each role assignment's full resource ID is returned via
  `extensionResourceId`.

> Note: `extensionResourceId` cannot be used in a sibling resource's `dependsOn`
> (ARM requires `dependsOn` IDs to match a declared resource's canonical
> identity, which rejects the computed extension ID) — hence it is used in `tags`
> and `outputs` instead.

The role-assignment **names** are deterministic GUIDs
(`guid(storageAccountId, principalId, roleDefinitionId)`), and the
`roleDefinitionId` is resolved with `subscriptionResourceId`. A correct
`extensionResourceId` resolution reproduces the exact ID of each deployed
role assignment.

## Parameters
- `principalId` — AAD object ID that receives the roles. Defaults to the repo
  owner's object ID; override with `--parameters principalId=<objectId>`.

## Deploy
```
az deployment group create -g ohadca-test-group --template-file extensionresourceid-simple/azuredeploy.json
```

> Requires `Microsoft.Authorization/roleAssignments/write` (Owner or User Access
> Administrator). Role assignments are deleted automatically when the storage
> account is deleted — they do **not** block cleanup.
