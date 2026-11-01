# Keep development URLs and generated files separate from the production build.
param([int]$Port = 4000)
$ErrorActionPreference = 'Stop'
$taskRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$taskPreviousEnvironment = $env:JEKYLL_ENV
Push-Location -LiteralPath $taskRoot
try {
    $env:JEKYLL_ENV = 'development'
    & bundle exec jekyll serve --host 127.0.0.1 --port $Port --destination _site-preview
    if ($LASTEXITCODE -ne 0) { throw 'Jekyll preview stopped with an error.' }
} finally {
    $env:JEKYLL_ENV = $taskPreviousEnvironment
    Pop-Location
}
