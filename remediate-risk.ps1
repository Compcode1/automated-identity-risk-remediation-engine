# 1. Connect to the Microsoft Graph Application Programming Interface (API)
Connect-MgGraph -Scopes "IdentityRiskyUser.Read.All", "IdentityRiskyUser.ReadWrite.All" -NoWelcome

# 2. Query the directory threat telemetry and store the results in a collection variable
$RiskyUsers = Get-MgRiskyUser -Top 5

# --- SIMULATION BLOCK FOR TESTING ---
# Overwrite the empty variable with a simulated threat payload to safely test the script logic.
$RiskyUsers = [PSCustomObject]@{
    Id                = "mock-guid-99999"
    UserPrincipalName = "simulated-compromised-user@yourtenant.com"
    RiskLevel         = "high"
    RiskState         = "atRisk"
}
# ------------------------------------

# 3. Process directory state via conditional branching logic
if ($null -eq $RiskyUsers) {
    Write-Host "Success: No risky users detected in the tenant. Directory is clean." -ForegroundColor Green
} else {
    Write-Host "Warning: Active threat telemetry detected!" -ForegroundColor Yellow
    
    # Loop through each individual risky user object found inside the collection variable
    foreach ($User in $RiskyUsers) {
        Write-Host "Processing remediation for target user: $($User.UserPrincipalName) (ID: $($User.Id))" -ForegroundColor Cyan
        
        # Logic check: If the target object matches our mock ID, handle it safely without calling the cloud
        if ($User.Id -eq "mock-guid-99999") {
            Write-Host "Simulation Action: Successfully invoked mock remediation command for $($User.UserPrincipalName)." -ForegroundColor Green
            Write-Host "Production Cmdlet [SIMULATED]: Invoke-MgDismissIdentityProtectionRiskyUser -UserId $($User.Id)" -ForegroundColor DarkGray
        } else {
            # Production Execution Pipeline for authentic tenant directory target resources
            try {
                Invoke-MgDismissIdentityProtectionRiskyUser -UserId $User.Id
                Write-Host "Production Success: Risk state cleared for $($User.UserPrincipalName)." -ForegroundColor Green
            } catch {
                Write-Error "Production Failure: Unable to clear risk state for $($User.UserPrincipalName). Reason: $_"
            }
        }
    }
}