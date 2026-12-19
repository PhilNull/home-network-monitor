# Home Network Monitor
# PowerShell Launcher for WSL

$Distro = "Ubuntu-24.04"
$ScriptPath = Join-Path $PSScriptRoot "network_scan.sh"

$ScriptPath = $ScriptPath.Replace('\', '/')
$LinuxPath = wsl.exe -d $Distro -- wslpath -a -u "$ScriptPath"

if ($LASTEXITCODE -ne 0) {
    exit 1  
}
wsl.exe -d $Distro -- bash "$LinuxPath"

exit $LASTEXITCODE
