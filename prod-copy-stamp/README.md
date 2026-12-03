# prod-copy-stamp

Production-style **stamping**: a parent that deploys the same nested module once per entry in a `tiers` array, via a `copy` loop. Each stamp is its own nested deployment creating a storage account + container.

```
prod-copy-stamp-deploy (parent)
├─ stamp-bronze → storage account (tag tier=bronze) + data container
└─ stamp-silver → storage account (tag tier=silver) + data container
```

## Azure templateHash (ground truth for hash verification)

| Template | templateHash (uint64) |
|---|---|
| parent (`azuredeploy.json`) | `5764035727415203610` |
| stamp-bronze (inline) | `10226172444006007472` |
| stamp-silver (inline) | `10226172444006007472` |

> **stamp-bronze and stamp-silver hash identically** even though they received different parameter values. `templateHash` is computed on the **template content only** — parameters don't affect it. A good test assertion.

## Deploy

```
az deployment group create -g ohadca-test-group --template-file prod-copy-stamp/azuredeploy.json
```
