param (
[Parameter(Mandatory)]    
[string]$subscriptionId,
[string]$location = "westeurope"
)

Connect-AzAccount -Subscription $subscriptionId

New-AzSubscriptionDeployment `
    -Location $location `
    -Name "Deploy-LogAnalyticsWorkspace-$location" `
    -TemplateFile "codeexamples/01_bicep_use_outputs_of_past_deployments/templates/logAnalyticsWorkspace/main.bicep" `
    -TemplateParameterFile "codeexamples/01_bicep_use_outputs_of_past_deployments/templates/logAnalyticsWorkspace/main.bicepparam" `
    -Verbose
