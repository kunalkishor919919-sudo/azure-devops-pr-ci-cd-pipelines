param(
    [Parameter(Mandatory=$true)][string]$AppName,
    [Parameter(Mandatory=$true)][string]$ResourceGroup
)
Write-Host "Deploying $AppName to Staging slot in $ResourceGroup..."
az webapp deployment slot swap --name $AppName --resource-group $ResourceGroup --slot staging --target-slot production