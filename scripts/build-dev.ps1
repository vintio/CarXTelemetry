param(
	[ValidateSet("Debug", "Release")]
	[string]$Configuration = "Debug",
	[string]$KinoModsDir
)

$ErrorActionPreference = "Stop"
$repositoryDir = Split-Path -Parent $PSScriptRoot
$localProps = Join-Path $repositoryDir "CarXTelemetry.local.props"

if (-not (Test-Path -LiteralPath $localProps)) {
	throw "Create CarXTelemetry.local.props from CarXTelemetry.local.props.example first."
}

[xml]$props = Get-Content -LiteralPath $localProps
if ([string]::IsNullOrWhiteSpace($KinoModsDir)) {
	$KinoModsDir = [string]$props.Project.PropertyGroup.KinoModsDir
}

if ([string]::IsNullOrWhiteSpace($KinoModsDir)) {
	throw "KinoModsDir is not configured."
}

$projectPath = Join-Path $repositoryDir "src\CarXTelemetry\CarXTelemetry.csproj"
$outputDir = Join-Path $repositoryDir "build\$Configuration"
$assemblyPath = Join-Path $outputDir "CarXTelemetry.dll"
$deployDir = Join-Path $KinoModsDir "CarXTelemetry"
$deployPath = Join-Path $deployDir "CarXTelemetry.dll"

dotnet msbuild $projectPath /t:Build /p:Configuration=$Configuration /p:Platform=AnyCPU /nologo
if ($LASTEXITCODE -ne 0) {
	throw "CarXTelemetry build failed."
}

if (-not (Test-Path -LiteralPath $assemblyPath)) {
	throw "Build output was not found: $assemblyPath"
}

New-Item -ItemType Directory -Path $deployDir -Force | Out-Null
Copy-Item -LiteralPath $assemblyPath -Destination $deployPath -Force

Write-Host "Built:    $assemblyPath"
Write-Host "Deployed: $deployPath"
