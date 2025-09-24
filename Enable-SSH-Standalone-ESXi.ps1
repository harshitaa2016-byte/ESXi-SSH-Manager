# Import VMware PowerCLI module
Import-Module VMware.PowerCLI

# Ignore certificate warnings
Set-PowerCLIConfiguration -InvalidCertificateAction Ignore -Confirm:$false | Out-Null

# List of ESXi hosts
$esxiHosts = @(
"esxi-name"


)

# Load stored secure credential from XML file
$username = "root"
$securePassword = Import-Clixml -Path "C:\secure\esxi-root.xml"
$cred = New-Object System.Management.Automation.PSCredential ($username, $securePassword)

# Loop through each ESXi host
foreach ($esxiHost in $esxiHosts) {
    try {
        Write-Host "Connecting to ESXi host: $esxiHost"
        $connection = Connect-VIServer -Server $esxiHost -Credential $cred -WarningAction SilentlyContinue -Force

        $vmhost = Get-VMHost -Server $connection

        if ($vmhost.ConnectionState -eq "Maintenance") {
            Write-Host "$esxiHost is in maintenance mode. Attempting to exit..." -ForegroundColor Cyan
            Set-VMHost -VMHost $vmhost -State Connected -Confirm:$false
            Start-Sleep -Seconds 5
            Write-Host "$esxiHost exited maintenance mode." -ForegroundColor Green
        }

        $sshService = Get-VMHostService -VMHost $vmhost | Where-Object { $_.Key -eq "TSM-SSH" }

        if (-not $sshService.Running) {
            Start-VMHostService -HostService $sshService -Confirm:$false
            Set-VMHostService -HostService $sshService -Policy "on"
            Write-Host "SSH enabled on $esxiHost" -ForegroundColor Green
        }
        else {
            Write-Host "SSH already running on $esxiHost" -ForegroundColor Yellow
        }

        Disconnect-VIServer -Server $connection -Confirm:$false
    }
    catch {
        Write-Host "Error connecting to ${esxiHost}: $($_.Exception.Message)" -ForegroundColor Red
    }
}



