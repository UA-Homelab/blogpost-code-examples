# Use Outputs from Past Deployments with Bicep

This folder contains code examples for my blog post **[Use Outputs from Past Deployments with Bicep](https://azureblog.urdl.me/posts/bicep-use-outputs-from-past-deployments/)**. The examples demonstrate how to reference and use outputs from previous Azure deployments in your Bicep templates.

## Prerequisites

1. **[Azure PowerShell](https://learn.microsoft.com/powershell/azure/install-az-ps)** (Az module, version 15.1.0 was used and tested)
2. **[Bicep CLI](https://learn.microsoft.com/azure/azure-resource-manager/bicep/install)** (version 0.39.26 was used and tested)
3. An active Azure subscription

## Usage

1. Clone this repository to your local device:
    ```
    git clone https://github.com/UA-Homelab/blogpost-code-examples.git
    ```

2. Deploy the log analytics workspace using the powershell script **01_deployLogAnalyticsWorkspace.ps1**
    ```
    ./01_deployLogAnalyticsWorkspace.ps1 -SubscriptionId <your subscription id>
    ```

3. Assign the policy to send all activity logs in the subscription to the log analytics that was created in the last step
    ```
    ./02_assignPolicy.ps1 -SubscriptionId <your subscription id>
    ```

