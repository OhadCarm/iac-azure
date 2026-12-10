# child-resources-unique (T2)

v1 **Shape-A** child resources, **uniqueString-named** (name-mapper bridge case). Identical structure to T1 (`blobServices/default` → `app-data`,`logs`; `fileServices/default` → `shared`), but the account name is a variable `[concat('ohadcachild', uniqueString(resourceGroup().id))]` (no `toLower`).

The code side can't resolve `uniqueString(resourceGroup().id)` (no deployment scope when scanning a repo); the cloud side can. Resolved to `ohadcachildhbmy3uyk7pvea` → so `uniqueString(resourceGroup().id)` for this RG = `hbmy3uyk7pvea`.

- **templateHash:** `7054604352374260995`
- **Export keeps children NESTED** (relative type + short name) — Shape A preserved.
- Cloud operations carry the resolved full names, e.g. `…/blobServices/containers` → `ohadcachildhbmy3uyk7pvea/default/app-data`.

Artifacts: `../deployments and exportTempaltes/{Deployment,ExportedTemplate}-child-resources-unique-deploy/`.

## Deploy
```
az deployment group create -g ohadca-test-group --template-file child-resources-unique/azuredeploy.json
```
