param(
    [ValidateSet("Debug", "Release")]
    [string]$Configuration = "Debug"
)

$ErrorActionPreference = "Stop"

$scriptDirectory = $PSScriptRoot
$projectRoot = Split-Path -Parent $scriptDirectory
$configurationLower = $Configuration.ToLower()
$preset = "windows-msvc-$configurationLower"
$buildDirectory = Join-Path $projectRoot "build\windows-msvc-$configurationLower"
$executableName = "ArchTech_ABTester.exe"

try
{
    Push-Location $projectRoot

    Write-Host ""
    Write-Host "ArchTech_ABTester Clean Build"
    Write-Host "Configuration: $Configuration"
    Write-Host "Preset:        $preset"
    Write-Host "Project root:  $projectRoot"
    Write-Host ""

    if (Test-Path $buildDirectory)
    {
        Write-Host "Deleting existing build directory..."
        Remove-Item $buildDirectory -Recurse -Force
    }

    Write-Host "Configuring project..."
    cmake --preset $preset

    Write-Host ""
    Write-Host "Building project..."
    cmake --build --preset $preset --parallel

    Write-Host ""
    Write-Host "Build completed successfully."

    $executable = Get-ChildItem `
        -Path $buildDirectory `
        -Filter $executableName `
        -Recurse `
        -File |
        Select-Object -First 1

    if ($null -eq $executable)
    {
        Write-Warning "Build succeeded, but $executableName was not found."
        exit 0
    }

    Write-Host "Executable:"
    Write-Host $executable.FullName
    Write-Host ""

    $answer = Read-Host "Run ArchTech_ABTester now? [Y/N]"

    if ($answer -match "^[Yy]")
    {
        Start-Process -FilePath $executable.FullName
    }
    else
    {
        Write-Host "Application was not started."
    }
}
catch
{
    Write-Host ""
    Write-Error $_
    exit 1
}
finally
{
    Pop-Location -ErrorAction SilentlyContinue
}
