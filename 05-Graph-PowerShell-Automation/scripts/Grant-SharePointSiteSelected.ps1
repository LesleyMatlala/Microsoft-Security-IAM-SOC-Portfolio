# Grant-SharePointSiteSelected.ps1
# Scopes least-privilege Sites.Selected read access to a single SharePoint site via Microsoft Graph

param(
    [Parameter(Mandatory=$true)][string]$AppClientId,
    [Parameter(Mandatory=$true)][string]$AppDisplayName,
    [Parameter(Mandatory=$true)][string]$AllowedSiteName,
    [Parameter(Mandatory=$true)][string]$RestrictedSiteName
)

Connect-MgGraph -Scopes "Sites.FullControl.All"

$AllowedSite = Get-MgSite -Search $AllowedSiteName | Select-Object -First 1
$RestrictedSite = Get-MgSite -Search $RestrictedSiteName | Select-Object -First 1

$Params = @{
    roles = @("read")
    grantedToIdentities = @(
        @{
            application = @{
                id = $AppClientId
                displayName = $AppDisplayName
            }
        }
    )
}

New-MgSitePermission -SiteId $AllowedSite.Id -BodyParameter $Params

Write-Host "--- Permissions on $AllowedSiteName ---" -ForegroundColor Green
Get-MgSitePermission -SiteId $AllowedSite.Id | Format-List Id, Roles, GrantedToIdentitiesV2

Write-Host "--- Permissions on $RestrictedSiteName ---" -ForegroundColor Red
Get-MgSitePermission -SiteId $RestrictedSite.Id | Format-List Id, Roles, GrantedToIdentitiesV2

