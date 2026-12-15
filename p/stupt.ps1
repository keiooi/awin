$ErrorActionPreference = "Stop"
# Enable TLSv1.2 for compatibility with older clients
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

$DownloadURL = 'https://keiooi.github.io/awin/p/stpwinupdate/stopupdate.cmd'
$DownloadURL2 = 'https://keiooi.github.io/awin/p/stpwinupdate/startupdate.cmd'
$DownloadURL3 = 'https://keiooi.github.io/awin/p/stpwinupdate/delay_update.cmd'


$rand = Get-Random -Maximum 1000
$isAdmin = [bool]([Security.Principal.WindowsIdentity]::GetCurrent().Groups -match 'S-1-5-32-544')
$FilePath = if ($isAdmin) { "$env:SystemRoot\Temp\stpw_$rand.cmd" } else { "$env:TEMP\stpw_$rand.cmd" }
$isact=Read-Host "win更新(1/2/3)关闭/开启/暂停到2999:"
if($isact -eq "1") {
    $response = Invoke-WebRequest -Uri $DownloadURL -UseBasicParsing
}
if($isact -eq "2") {
    $response = Invoke-WebRequest -Uri $DownloadURL2 -UseBasicParsing
}
if($isact -eq "3") {
    $response = Invoke-WebRequest -Uri $DownloadURL3 -UseBasicParsing
}


$ScriptArgs = "$args "
$prefix = "@REM $rand `r`n"
$content = $prefix + $response
Set-Content -Path $FilePath -Value $content

Start-Process $FilePath $ScriptArgs -Wait

$FilePaths = @("$env:TEMP\stpw*.cmd", "$env:SystemRoot\Temp\stpw*.cmd")
foreach ($FilePath in $FilePaths) { Get-Item $FilePath | Remove-Item }
