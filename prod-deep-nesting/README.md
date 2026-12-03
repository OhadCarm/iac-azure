# prod-deep-nesting

Production-style **deep nesting**: three levels of `Microsoft.Resources/deployments`, with the real storage account created at the deepest level and its name bubbled back up through each level's outputs.

```
prod-deep-nesting-deploy (parent)
└─ level-1 (nested deployment)
   └─ level-2 (nested deployment)
      └─ Microsoft.Storage/storageAccounts   (the only real resource)
```

## Azure templateHash (ground truth for hash verification)

| Template | templateHash (uint64) |
|---|---|
| parent (`azuredeploy.json`) | `1094738380191121341` |
| level-1 (inline) | `5138776808989918365` |
| level-2 (inline) | `17582237165365408806` |

Each level is a distinct template, so each has a distinct hash.

## Deploy

```
az deployment group create -g ohadca-test-group --template-file prod-deep-nesting/azuredeploy.json
```
