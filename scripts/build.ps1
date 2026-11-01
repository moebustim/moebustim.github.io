# Build the production site without publishing it.
$ErrorActionPreference = 'Stop'
$taskRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$taskPreviousEnvironment = $env:JEKYLL_ENV
Push-Location -LiteralPath $taskRoot
try {
    $env:JEKYLL_ENV = 'production'
    & bundle exec jekyll build --destination _site
    if ($LASTEXITCODE -ne 0) { throw 'Production Jekyll build failed.' }
} finally {
    $env:JEKYLL_ENV = $taskPreviousEnvironment
    Pop-Location
}
