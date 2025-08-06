Write-Host " Running Smoke Tests"

# Ping VM Public IP
$vm = az vm show -g $env:RESOURCE_GROUP -n vm-dev --query publicIps -o tsv
if (Test-Connection -ComputerName $vm -Count 2 -Quiet) {
  Write-Host " VM is reachable"
} else {
  Write-Host " VM unreachable"
  exit 1
}

# Test SQL DB connection
$sqlServer = "<sqlserver>.database.windows.net"
if (Test-NetConnection -ComputerName $sqlServer -Port 1433) {
  Write-Host " SQL server port open"
} else {
  Write-Host " SQL port closed"
  exit 1
}



// - powershell: |
    ./scripts/smoke-tests.ps1
  displayName: 'Run Smoke Tests' //
