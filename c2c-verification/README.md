# c2c-verification

Real, deployed ARM templates for verifying **code-to-cloud (c2c) correlation** in the portal for the ARM template-hash bugs we fixed. Each template was written so that, before the fix, its code-side `templateHash` would not match Azure's (or the file would not even parse); after the fix it does. Resources use literal names prefixed `c2c-` so they are easy to find in the portal, and the name needs no resolver — the c2c key `templateHash ## type ## name` matches directly on both sides.

All five were deployed to `ohadca-test-group` (eastus, `dev-play`) and **left in place** for portal verification. For each, the deployment's `templateHash`, `calculateTemplateHash` on the raw file bytes, and our own code-side hasher all agree.

| Template | Deployment | Resource(s) | templateHash | Bug fixed |
|---|---|---|---|---|
| `c2c_comments.json` | `c2c-comments` | `c2c-comments-nsg` | `11221863414367258281` | `//` and `/* */` comments (WZ-150749, lenient parsing) |
| `c2c_bom.json` | `c2c-bom` | `c2c-bom-nsg` | `8682861039990978005` | leading UTF-8 BOM (WZ-150749, lenient parsing) |
| `c2c_trailing_commas.json` | `c2c-trailing-commas` | `c2c-trailing-commas-nsg` | `3064652454757837224` | trailing commas (WZ-150749, lenient parsing) |
| `c2c_key_casing.json` | `c2c-key-casing` | `c2c-keycasing-nsg` | `6473087847660724344` | non-standard key casing (#183438, merged) |
| `c2c_child_resources.json` | `c2c-child-resources` | `c2c-childres-nsg` + child rule `c2c-childres-rule` | `17919578774381332697` | nested child resource key order (#182352, merged) |

## Caveat for portal verification
- The **key-casing** and **child-resource** fixes are merged to develop and rolling out, so those should correlate once the scanner version with the fix reaches the tenant's ring.
- The **comments / BOM / trailing-commas** fix (WZ-150749) is behind the `ARMLenientJSONParsing` flag (default **off**) and not yet merged. Those three will only correlate once that PR ships and the flag is enabled for the tenant.
- Correlation also requires this repo (or wherever these files live) to be scanned by Wiz Code for the tenant whose cloud connector covers the `dev-play` subscription, and the deployed bytes to equal the scanned bytes (they do — deploy was from these exact files).

Deployment records: `../deployments and exportTempaltes/Deployment-c2c-*`.

## Deploy
```
az deployment group create -g ohadca-test-group -n c2c-comments        --template-file c2c-verification/c2c_comments.json
az deployment group create -g ohadca-test-group -n c2c-bom             --template-file c2c-verification/c2c_bom.json
az deployment group create -g ohadca-test-group -n c2c-trailing-commas --template-file c2c-verification/c2c_trailing_commas.json
az deployment group create -g ohadca-test-group -n c2c-key-casing      --template-file c2c-verification/c2c_key_casing.json
az deployment group create -g ohadca-test-group -n c2c-child-resources --template-file c2c-verification/c2c_child_resources.json
```
