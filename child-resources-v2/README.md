# child-resources-v2 (T3)

v2 (`languageVersion 2.0`) child resources. **v2 forbids nested `resources` arrays** under a symbolic resource (*"Resource is using symbolic names, so it cannot declare nested resources"*), and **v2 has no `parent` property** (*"Could not find member 'parent'"* — that's Bicep-only). So parent→child is expressed as **separate symbolic resources**, each with the **full type path** and a **`parentName/childName` full name**, linked by `dependsOn` on the parent's symbolic name.

Structure: storage account + `blobServices/default` + two containers (`app-data`, `logs`). Name functions: `concat`, `uniqueString`, `resourceGroup`, `format`, `variables`.

- **templateHash:** `11518250081234721328`
- **Export keeps the symbolic map** — children stay separate symbolic entries with full type + full `format('{0}/default/…')` names (never nested).
- Cloud operations are identical in shape to v1: full type + resolved full name, e.g. `…/blobServices/containers` → `ohadcav2chbmy3uyk7pvea/default/app-data`.

Artifacts: `../deployments and exportTempaltes/{Deployment,ExportedTemplate}-child-resources-v2-deploy/`.

## Deploy
```
az deployment group create -g ohadca-test-group --template-file child-resources-v2/azuredeploy.json
```
