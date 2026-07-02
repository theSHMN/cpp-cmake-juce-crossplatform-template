param(
    [Parameter(
        Mandatory = $true,
        Position = 0,
        HelpMessage = "Enter the Git commit message."
    )]
    [ValidateNotNullOrEmpty()]
    [string]$Message,

    [string]$Remote = "origin"
)

$ErrorActionPreference = "Stop"

$scriptDirectory = $PSScriptRoot
$projectRoot = Split-Path -Parent $scriptDirectory

try
{
    Push-Location $projectRoot

    Write-Host ""
    Write-Host "ArchTech_ABTester Git Commit and Push"
    Write-Host "Commit message: $Message"
    Write-Host ""

    git rev-parse --is-inside-work-tree *> $null

    if ($LASTEXITCODE -ne 0)
    {
        throw "Not inside a Git repository."
    }

    $changes = git status --porcelain

    if ([string]::IsNullOrWhiteSpace(($changes -join "")))
    {
        Write-Host "There are no changed files to commit."
        exit 0
    }

    Write-Host "Changed files:"
    git status --short

    Write-Host ""
    Write-Host "Staging all changed files..."
    git add --all

    Write-Host "Creating commit..."
    git commit -m $Message

    $branch = git branch --show-current

    if ([string]::IsNullOrWhiteSpace($branch))
    {
        throw "Git is in a detached HEAD state. Cannot determine which branch to push."
    }

    Write-Host ""
    Write-Host "Pushing branch '$branch' to remote '$Remote'..."

    git rev-parse --abbrev-ref --symbolic-full-name "@{upstream}" *> $null

    if ($LASTEXITCODE -eq 0)
    {
        git push
    }
    else
    {
        Write-Host "No upstream branch found. Creating one..."
        git push --set-upstream $Remote $branch
    }

    Write-Host ""
    Write-Host "Commit and push completed successfully."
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
