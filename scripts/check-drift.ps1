<#
.SYNOPSIS
    Detects Terraform state drift across Landing Zone environments.
#>
param(
    [string]$EnvironmentPath = ".\environments\prod"
)

Set-Location $EnvironmentPath
terraform init -backend=true
terraform plan -detailed-exitcode
if ($LASTEXITCODE -eq 2) {
    Write-Warning "Infrastructure drift detected in $EnvironmentPath!"
    exit 2
}
Write-Output "No drift detected in $EnvironmentPath."
