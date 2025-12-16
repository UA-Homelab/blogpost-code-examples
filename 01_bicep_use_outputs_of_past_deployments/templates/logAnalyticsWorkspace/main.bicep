targetScope = 'subscription'

param applicationName string = 'Monitor'
param location string

@allowed([
  'Prod'
  'Test'
  'Dev'
  'QA'
  'Sandbox'
  'Staging'
  'Demo'
])
param environment string
param index string = '001'
param logAnalyticsWorkspaceSkuName string = 'PerGB2018'

var resourceNameSuffix = toLower('${replace(applicationName, ' ', '')}-${environment}-${location}-${index}')
var logAnalyticsWorkspaceName = 'law-${resourceNameSuffix}'
var resourceGroupName = 'rg-${resourceNameSuffix}'
var tags = {
  Application: applicationName
  Environment: environment
  templateSource: 'azureblog.urdl.me'
}

resource resourceGroup 'Microsoft.Resources/resourceGroups@2021-04-01' = {
  name: resourceGroupName
  location: location
  tags: tags
}

module logAnalyticsWorkspace 'br/public:avm/res/operational-insights/workspace:0.14.2' = {
  name: 'Deploy-${logAnalyticsWorkspaceName}'
  scope: resourceGroup
  params: {
    name: logAnalyticsWorkspaceName
    location: location
    skuName: logAnalyticsWorkspaceSkuName
    tags: tags
  }
}

output logAnalyticsWorkspaceName string = logAnalyticsWorkspace.outputs.name
output logAnalyticsWorkspaceId string = logAnalyticsWorkspace.outputs.resourceId
output resourceGroupName string = resourceGroup.name
output resourceGroupId string = resourceGroup.id
output subscriptionId string = subscription().subscriptionId
