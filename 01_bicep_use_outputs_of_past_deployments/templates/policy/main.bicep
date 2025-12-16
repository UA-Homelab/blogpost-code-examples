targetScope = 'subscription'

param location string

@description('The subscription ID where the Log Analytics Workspace is deployed. If not provided, the current subscription ID will be used. Override this value, if the workspace is in a different subscription.')
param logAnalyticsWorkspaceSubscriptionId string = subscription().subscriptionId

@description('The name of the deployment that created the Log Analytics Workspace. The default value assumes the deployment name follows the pattern "Deploy-LogAnalyticsWorkspace-$(location)".')
param logAnalyticsWorkspaceDeploymentName string = 'Deploy-LogAnalyticsWorkspace-${location}'

var policyAssignmentDisplayName = 'Configure Azure Activity logs to stream to specified Log Analytics workspace'
var policyDefinitionId = '/providers/Microsoft.Authorization/policyDefinitions/2465583e-4e78-4c15-b6be-a36cbc7c8b0f'

resource existingLogAnalyticsDeployment 'Microsoft.Resources/deployments@2021-04-01' existing = {
  name: logAnalyticsWorkspaceDeploymentName
  scope: subscription(logAnalyticsWorkspaceSubscriptionId)
}

module assignPolicy 'modules/policyAssignmentSubscriptionScope.bicep' = {
  scope: subscription()
  params: {
    location: location
    name: guid(subscription().subscriptionId, policyDefinitionId, logAnalyticsWorkspaceDeploymentName, location)
    displayName: policyAssignmentDisplayName
    policyDefinitionId: policyDefinitionId
    parameters: {
      logAnalytics: {
        value: existingLogAnalyticsDeployment.properties.outputs.logAnalyticsWorkspaceId.value
      }
    }
  }
}

output policyAssignmentId string = assignPolicy.outputs.policyAssignmentId
output policyAssignmentName string = assignPolicy.outputs.policyAssignmentName
output policyAssignmentPrincipalId string = assignPolicy.outputs.policyAssignmentPrincipalId
