@description('Short lowercase project code used in the storage account name.')
param project string = 'contoso'

@description('Deployment environment.')
@allowed([ 'dev', 'test', 'prod' ])
param environment string = 'dev'

@description('Azure region. Defaults to the resource group location.')
param location string = resourceGroup().location

// Bicep string interpolation + functions; take() keeps it within the 24-char limit.
var storageAccountName = toLower(take('${project}bicep${uniqueString(resourceGroup().id)}', 24))

resource storageAccount 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: storageAccountName
  location: location
  sku: {
    name: 'Standard_LRS'
  }
  kind: 'StorageV2'
  tags: {
    environment: environment
    language: 'bicep'
  }
  properties: {
    minimumTlsVersion: 'TLS1_2'
    supportsHttpsTrafficOnly: true
    allowBlobPublicAccess: false
    publicNetworkAccess: 'Disabled'
  }
}

// Strongly-typed runtime references (a Bicep convenience over raw ARM reference()).
output storageAccountName string = storageAccount.name
output storageAccountId string = storageAccount.id
output primaryBlobEndpoint string = storageAccount.properties.primaryEndpoints.blob
