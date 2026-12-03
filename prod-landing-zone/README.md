# prod-landing-zone

Production-style **landing zone**: a parent template orchestrating three nested **module** deployments with inner scope and output chaining.

```
prod-landing-zone-deploy (parent)
├─ mod-network    → VNet (10.0.0.0/16) with app + data subnets
├─ mod-storage    → storage account + app-data container
└─ mod-identity   → user-assigned identity + role assignment
                    (Storage Blob Data Contributor on mod-storage's account)
```

`mod-identity` consumes `mod-storage`'s output (the storage account name) and grants its managed identity RBAC on it — a realistic cross-module dependency.

## Azure templateHash (ground truth for hash verification)

| Template | templateHash (uint64) |
|---|---|
| parent (`azuredeploy.json`) | `6176953586808754109` |
| mod-network (inline) | `1565121864079866400` |
| mod-storage (inline) | `7558877787532273053` |
| mod-identity (inline) | `14753821598718904507` |

The parent hash is for the whole file; each child hash is for that nested deployment's `properties.template` object only.

## Deploy

```
az deployment group create -g ohadca-test-group --template-file prod-landing-zone/azuredeploy.json
```
