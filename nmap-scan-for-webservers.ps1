Set-Location "C:\Dev\nmap"    # Nmap installer, was extracted her with 7Zip.

$intStart = 1
$intEnd   = 254

$cmd = '.\nmap.exe -p 80,443 -sV --script=http-server-header 192.168.{ii}.0/24 > "C:\Dev\nmap\{ii}.txt"'

Clear-Host 

$i = $intStart
while ( $i -le $intEnd ) {
    Write-Host "Scanning 192.168.$i.0/24" -foregroundcolor Yellow
    Invoke-Expression ( $cmd -replace '{ii}', $i )
    $i++
}
Write-Host "Scanning completed." -ForegroundColor Green

<#
    Review each TXT file (search for IIS) to locate the webservers.
    Patch, delete or uninstall the IIS instances that are not needed.
#>