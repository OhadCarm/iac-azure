# arm-v2-nested

A **nested** ARM language-version 2.0 template: a v2 parent whose `Microsoft.Resources/deployments` child carries an inline template that is **also** `languageVersion 2.0`.

```
arm-v2-nested (parent, languageVersion 2.0)
└─ storageModule  (Microsoft.Resources/deployments, inner scope)
   └─ inline template (languageVersion 2.0) → storage account
```

## What to notice

- **Both** the parent and the nested inline template declare `"languageVersion": "2.0"` and use the symbolic `resources` object form.
- The nested deployment is a symbolic-named resource (`storageModule`) in the parent's `resources` object.
- The parent surfaces the child's output with `reference('storageModule').outputs.storageAccountName.value` (symbolic reference to a nested deployment).

## Deploy

```
az deployment group create -g ohadca-test-group --template-file arm-v2-nested/azuredeploy.json
```
