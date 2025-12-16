param (
[Parameter(Mandatory)]    
[string]$subscriptionId,
[string]$location = "westeurope"
)

Connect-AzAccount -Subscription $subscriptionId

New-AzSubscriptionDeployment `
    -Location $location `
    -Name "Assign-Policy-SendActivityLogsToLogAnalytics-$location" `
    -TemplateFile "codeexamples/01_bicep_use_outputs_of_past_deployments/templates/policy/main.bicep" `
    -TemplateParameterFile "codeexamples/01_bicep_use_outputs_of_past_deployments/templates/policy/main.bicepparam" `
    -Verbose
