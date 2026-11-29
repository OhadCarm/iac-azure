# take-names

Three storage accounts whose names use the ARM `take` function.

| Resource name expression | What `take` does | Other functions |
|---|---|---|
| `[take('ohadcatakesample0001', 14)]` | first 14 chars of a literal | — |
| `[take(concat('ohadcatakefull', uniqueString(resourceGroup().id)), 24)]` | caps the name at the 24-char storage limit | `concat`, `uniqueString`, `resourceGroup` |
| `[concat('ohadcatk', take(uniqueString(resourceGroup().id), 10))]` | first 10 chars of a `uniqueString` | `concat`, `uniqueString`, `resourceGroup` |

- `take(value, n)` → the first `n` characters of a string (or first `n` elements of an array). If `n` ≥ length, the whole value is returned.
- The middle case is the real-world reason `take` shows up in names: a prefix + 13-char `uniqueString` can exceed the 24-char storage-account limit, so `take(..., 24)` trims it to fit.

All three are `Standard_LRS`, public network access disabled, TLS 1.2 (policy-compliant).

## Deploy

```
az deployment group create \
  --resource-group ohadca-test-group \
  --template-file take-names/azuredeploy.json
```
