# Automated Identity Risk Remediation Engine

An automated response pipeline built in PowerShell using the Microsoft Graph SDK to detect, isolate, and remediate high-risk user identities within Microsoft Entra ID.

## Why This Project Matters
In enterprise cloud security, waiting for an administrator to manually review security alerts creates a dangerous window of exposure during an identity compromise. This script solves that problem by providing an automated triage mechanism that instantly checks for risky users and simulates the remediation containment steps required to secure a tenant.

## Key Features
* **Automated Telemetry Checks:** Queries the Microsoft Graph API for active identity risk signals.
* **Conditional Response Flow:** Intelligently branches logic depending on whether the tenant directory is clean or compromised.
* **Safe Simulation Engine:** Includes a hardcoded mock threat object block, allowing engineers to safely test the script's remediation logic without executing live write-actions against production accounts.

## Prerequisites
To run this script locally on a Mac, you need:
* **Homebrew:** To manage macOS packages.
* **PowerShell 7.x+ (`pwsh`):** Running natively on macOS.
* **Microsoft Graph PowerShell SDK:** Installed via the PowerShell Gallery.

## How It Works

The script operates in three simple phases:

1. **Authentication:** Establishes a secure connection to your Entra ID tenant using the required delegated permissions (`IdentityRiskyUser.Read.All` and `IdentityRiskyUser.ReadWrite.All`).
2. **Evaluation:** Gathers the top 5 riskiest users from the directory. If the simulation testing block is active, it safely overrides the dataset with a mock identity so you can verify the engine's mechanics without touching live accounts.
3. **Remediation:** Loops through the flagged targets, isolates their core metadata, and processes them through the remediation pipeline using the `Invoke-MgDismissIdentityProtectionRiskyUser` cmdlet to clear the risk state.

## How to Run the Project
1. Open Visual Studio Code and launch the integrated PowerShell terminal by typing:
   ```
   pwsh
   ```
2. Run the script directly from your project folder:
   
   ./remediate-risk.ps1
   ```