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
4. **User-assigned managed identity** `testextensionResourceId-<hash>` — its
   **name** is built from `extensionResourceId` (free resource, exists only to
   carry the function in a resource name).

## Where `extensionResourceId` is used
- **In a resource name** (the managed identity):
  ```
  concat('testextensionResourceId-',
         uniqueString(extensionResourceId(<storageAccountId>,
                                          'Microsoft.Authorization/roleAssignments',
                                          <readerAssignmentName>)))
  ```
  The resolved name always starts with `testextensionResourceId-`, so it is easy
  to find. The 13-character suffix is a hash of the **full** extension resource
  ID, so it only matches if `extensionResourceId` is resolved exactly.
  The raw ID can't be concatenated into a name directly: it contains `/` and `.`
  and is over 200 characters long, which no resource type accepts as a name.
  The resolved name is also returned in the `identityName` output.
- **Inside the storage-account resource** (`tags`): two tags
  (`readerRoleAssignmentId`, `blobReaderRoleAssignmentId`) store each role
  assignment's full ID, each computed with
  `extensionResourceId(<storageAccountId>, 'Microsoft.Authorization/roleAssignments', <name>)`.
- **In the outputs**: each role assignment's full resource ID is returned via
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
