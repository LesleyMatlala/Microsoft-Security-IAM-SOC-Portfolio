# Export-EntraUserAudit.ps1
# Audits Entra ID user sign-in activity and exports a compliance CSV report

Connect-MgGraph -Scopes "User.Read.All", "AuditLog.Read.All"

New-Item -ItemType Directory -Path "C:\IAM-Audits" -Force | Out-Null
$Users = Get-MgUser -All -Property Id, DisplayName, UserPrincipalName, AccountEnabled, SignInActivity

$AuditReport = $Users | Select-Object DisplayName,
    UserPrincipalName,
    AccountEnabled,
    @{Name="LastInteractiveSignIn"; Expression={$_.SignInActivity.LastSignInDateTime}},
    @{Name="LastNonInteractiveSignIn"; Expression={$_.SignInActivity.LastNonInteractiveSignInDateTime}}

$AuditReport | Format-Table -AutoSize
$AuditReport | Export-Csv -Path "C:\IAM-Audits\EntraID-User-Audit.csv" -NoTypeInformation

