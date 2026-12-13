# subscription-simple

Two simple (non-nested) storage accounts whose names use the **`subscription()`** function — for verifying a `subscription()` resolver.

| Resource name expression | accessor |
|---|---|
| `[concat('subscrid', uniqueString(subscription().subscriptionId))]` | `subscription().subscriptionId` (the GUID) |
| `[concat('subfull', uniqueString(subscription().id))]` | `subscription().id` (`/subscriptions/<guid>`) |

The raw `subscriptionId` (hyphenated GUID) and `id` (slash path) aren't valid storage-account names, so each is wrapped in `uniqueString` (which your resolver already handles). A correct `subscription()` resolution + `uniqueString` produces the exact deployed name.

## Deploy
```
az deployment group create -g ohadca-test-group --template-file subscription-simple/azuredeploy.json
```
