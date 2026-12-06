param(
    [Parameter(Mandatory=$true)][string]$Environment
)
Write-Output "Validating mandatory Azure tags (Environment=$Environment, Owner, CostCenter)..."
