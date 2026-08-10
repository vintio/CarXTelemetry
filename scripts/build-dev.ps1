param(
	[ValidateSet("Debug", "Release")]
	[string]$Configuration = "Debug",
	[string]$KinoDevDir
)

$ErrorActionPreference = "Stop"
$repositoryDir = Split-Path -Parent $PSScriptRoot
$localProps = Join-Path $repositoryDir "CarXTelemetry.local.props"

if (-not (Test-Path -LiteralPath $localProps)) {
	throw "Create CarXTelemetry.local.props from CarXTelemetry.local.props.example first."
}

[xml]$props = Get-Content -LiteralPath $localProps
if ([string]::IsNullOrWhiteSpace($KinoDevDir)) {
	$KinoDevDir = [string]$props.Project.PropertyGroup.KinoDevDir
}

if ([string]::IsNullOrWhiteSpace($KinoDevDir)) {
	throw "KinoDevDir is not configured."
}

$projectPath = Join-Path $repositoryDir "src\CarXTelemetry\CarXTelemetry.csproj"
$outputDir = Join-Path $repositoryDir "build\$Configuration"
$assemblyPath = Join-Path $outputDir "CarXTelemetry.dll"
$packageDir = Join-Path $repositoryDir "build\packages"
$archivePath = Join-Path $packageDir "CarXTelemetry.zip"
$deployPath = Join-Path $KinoDevDir "CarXTelemetry.zip"

dotnet msbuild $projectPath /t:Build /p:Configuration=$Configuration /p:Platform=AnyCPU /nologo
if ($LASTEXITCODE -ne 0) {
	throw "CarXTelemetry build failed."
}

if (-not (Test-Path -LiteralPath $assemblyPath)) {
	throw "Build output was not found: $assemblyPath"
}

New-Item -ItemType Directory -Path $packageDir -Force | Out-Null
New-Item -ItemType Directory -Path $KinoDevDir -Force | Out-Null
if (Test-Path -LiteralPath $archivePath) {
	Remove-Item -LiteralPath $archivePath -Force
}

Compress-Archive -LiteralPath $assemblyPath -DestinationPath $archivePath -CompressionLevel Optimal
Copy-Item -LiteralPath $archivePath -Destination $deployPath -Force

Write-Host "Built:    $assemblyPath"
Write-Host "Packaged: $archivePath"
Write-Host "Deployed: $deployPath"
