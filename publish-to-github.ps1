param(
  [Parameter(Mandatory = $true)]
  [string]$RepoUrl,
  [string]$Branch = "main"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath "index.html")) {
  throw "Please run this script inside the github-pages folder."
}

if (-not (Test-Path -LiteralPath ".git")) {
  git init
}

git branch -M $Branch

git add .
git commit -m "Deploy product description generator" 2>$null

$existingRemote = git remote get-url origin 2>$null
if ($LASTEXITCODE -eq 0) {
  git remote set-url origin $RepoUrl
} else {
  git remote add origin $RepoUrl
}

git push -u origin $Branch
