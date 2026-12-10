# child-resources-param (T1)

v1 **Shape-A** child resources, **parameter-named** (deterministic control). Storage account with two child families under one parent:
- `blobServices/default` → containers `app-data`, `logs`
- `fileServices/default` → share `shared`

Name functions: `parameters`, `resourceId` only. Deploy with `azuredeploy.parameters.json` (`storageAccountName = ohadcachildt1sa`).

- **templateHash:** `3879669768163686842`
- **Export keeps children NESTED** (relative type `blobServices` / short name `default`), i.e. Shape A is preserved in the exported template.
- Cloud operations carry the assembled full type + resolved name, e.g. `Microsoft.Storage/storageAccounts/blobServices/containers` → `ohadcachildt1sa/default/app-data`.

Artifacts: `../deployments and exportTempaltes/{Deployment,ExportedTemplate}-child-resources-param-deploy/`.

## Deploy
```
az deployment group create -g ohadca-test-group --template-file child-resources-param/azuredeploy.json --parameters child-resources-param/azuredeploy.parameters.json
```
