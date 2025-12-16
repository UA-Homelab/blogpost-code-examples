targetScope = 'subscription'

param location string
param name string
param displayName string
param policyDefinitionId string
param parameters object = {}
param enforcementMode string = 'Default'


resource policyAssignment 'Microsoft.Authorization/policyAssignments@2020-09-01' = {
  name: name
  location: location
  identity: {
    type: 'SystemAssigned'
  }
  properties: {
    displayName: displayName
    enforcementMode: enforcementMode
    policyDefinitionId: policyDefinitionId
    parameters: parameters
  }
}

output policyAssignmentId string = policyAssignment.id
output policyAssignmentName string = policyAssignment.name
output policyAssignmentPrincipalId string = policyAssignment.identity.principalId
