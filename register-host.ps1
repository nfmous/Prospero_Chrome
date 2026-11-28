param(
  [Parameter(Mandatory)][ValidateSet('Chrome','Edge','Brave')][string]$Browser,
  [Parameter(Mandatory)][ValidatePattern('^[a-p]{32}$')][string]$ExtensionId,
  [Parameter(Mandatory)][ValidateScript({ Test-Path -LiteralPath $_ -PathType Leaf })][string]$ProsperoPath
)
$ErrorActionPreference = 'Stop'
$hostName = 'app.prospero.trade_links'
$folder = Join-Path $env:LOCALAPPDATA 'Prospero\NativeMessaging'
New-Item -ItemType Directory -Force -Path $folder | Out-Null
$manifestPath = Join-Path $folder "$hostName-$Browser.json"
$manifest = @{ name=$hostName; description='Prospero trade link receiver'; path=(Resolve-Path -LiteralPath $ProsperoPath).Path; type='stdio'; allowed_origins=@("chrome-extension://$ExtensionId/") }
$json = $manifest | ConvertTo-Json -Depth 3
[IO.File]::WriteAllText($manifestPath, $json, [Text.UTF8Encoding]::new($false))
$vendor = switch ($Browser) { Chrome {'Google\Chrome'} Edge {'Microsoft\Edge'} Brave {'BraveSoftware\Brave-Browser'} }
$key = "HKCU:\Software\$vendor\NativeMessagingHosts\$hostName"
New-Item -Path $key -Force | Out-Null
Set-Item -Path $key -Value $manifestPath
Write-Host "Registered Prospero for $Browser extension $ExtensionId"
