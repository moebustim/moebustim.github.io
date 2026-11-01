# Deterministic responsive derivatives using Windows/.NET System.Drawing.
# Run from any directory: powershell -File scripts/optimize_images.ps1
# Originals are never modified. Re-running updates _data/images.json.
# The profile keeps its original pixels/compression; Python replaces private
# metadata with the public rights notice from _data/image_rights.json.
# PrivateRoot overrides WEBSITE_PRIVATE_DIR; default: <repo>/privat.
# OutputRoot allows isolated checks; normal Jekyll builds never run this script.
param(
    [string]$PrivateRoot = $env:WEBSITE_PRIVATE_DIR,
    [string]$OutputRoot
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$taskRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
if ([string]::IsNullOrWhiteSpace($PrivateRoot)) { $PrivateRoot = Join-Path $taskRoot 'privat' }
if ([string]::IsNullOrWhiteSpace($OutputRoot)) { $OutputRoot = $taskRoot }
$taskPrivateRoot = [IO.Path]::GetFullPath($PrivateRoot)
$taskPublishRoot = [IO.Path]::GetFullPath($OutputRoot)
$taskImageRoot = Join-Path $taskPrivateRoot 'assets/images'
$taskJpegEncoder = [Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object MimeType -eq 'image/jpeg'
$taskSpecs = @(
    @{ Name = 'time-dep-learning.png'; Widths = @(400,800); Format = 'jpg'; Quality = 92 },
    @{ Name = 'fermi-learning.png'; Widths = @(400,800); Format = 'jpg'; Quality = 92 },
    @{ Name = 'gibbs-simulation.png'; Widths = @(400,800); Format = 'png' },
    @{ Name = 'my-website.png'; Widths = @(400,800); Format = 'png' },
    @{ Name = 'quntera-touqan-website.png'; Widths = @(400,800); Format = 'png' }
)
$taskRequiredInputs = @($taskSpecs | ForEach-Object { Join-Path $taskImageRoot $_.Name }) + @(Join-Path $taskImageRoot 'profile.jpg')
foreach ($taskInput in $taskRequiredInputs) {
    if (-not (Test-Path -LiteralPath $taskInput -PathType Leaf)) {
        throw "Missing private image: $taskInput. Set -PrivateRoot or WEBSITE_PRIVATE_DIR. Jekyll builds do not need private inputs."
    }
}
$taskPython = Get-Command python -ErrorAction Stop
$taskAuditRoot = [IO.Path]::GetFullPath((Join-Path $taskPrivateRoot '_audit'))
$taskStageRoot = Join-Path $taskAuditRoot ('image-stage-' + [Guid]::NewGuid().ToString('N'))
$taskOutputRoot = Join-Path $taskStageRoot 'assets/images'
[IO.Directory]::CreateDirectory($taskOutputRoot) | Out-Null

function Publish-ImageFile([string]$Destination, [byte[]]$Bytes) {
    $taskParent = [IO.Path]::GetDirectoryName($Destination)
    [IO.Directory]::CreateDirectory($taskParent) | Out-Null
    $taskTemporary = Join-Path $taskParent ('.image-' + [Guid]::NewGuid().ToString('N'))
    try {
        [IO.File]::WriteAllBytes($taskTemporary, $Bytes)
        if ([IO.File]::Exists($Destination)) {
            [IO.File]::Replace($taskTemporary, $Destination, [NullString]::Value)
        } else {
            [IO.File]::Move($taskTemporary, $Destination)
        }
    } finally {
        if ([IO.File]::Exists($taskTemporary)) { [IO.File]::Delete($taskTemporary) }
    }
}

try {
$taskManifest = @()
foreach ($taskSpec in $taskSpecs) {
    $taskSourcePath = Join-Path $taskImageRoot $taskSpec.Name
    $taskImage = [Drawing.Image]::FromFile($taskSourcePath)
    try {
        # Bake EXIF orientation into the pixels before discarding metadata.
        if ($taskImage.PropertyIdList -contains 274) {
            $taskOrientation = [BitConverter]::ToUInt16($taskImage.GetPropertyItem(274).Value,0)
            $taskRotation = switch ($taskOrientation) {
                2 { 'RotateNoneFlipX' }
                3 { 'Rotate180FlipNone' }
                4 { 'Rotate180FlipX' }
                5 { 'Rotate90FlipX' }
                6 { 'Rotate90FlipNone' }
                7 { 'Rotate270FlipX' }
                8 { 'Rotate270FlipNone' }
                default { 'RotateNoneFlipNone' }
            }
            $taskImage.RotateFlip([Drawing.RotateFlipType]::$taskRotation)
        }
        $taskVariants = @()
        foreach ($taskWidth in $taskSpec.Widths) {
            $taskHeight = [int][Math]::Round($taskImage.Height * $taskWidth / $taskImage.Width)
            $taskPixelFormat = if ($taskSpec.Format -eq 'png') { [Drawing.Imaging.PixelFormat]::Format32bppArgb } else { [Drawing.Imaging.PixelFormat]::Format24bppRgb }
            $taskBitmap = New-Object Drawing.Bitmap($taskWidth,$taskHeight,$taskPixelFormat)
            $taskGraphics = [Drawing.Graphics]::FromImage($taskBitmap)
            $taskAttributes = New-Object Drawing.Imaging.ImageAttributes
            $taskStream = New-Object IO.MemoryStream
            try {
                $taskBitmap.SetResolution(96,96)
                $taskGraphics.CompositingQuality = [Drawing.Drawing2D.CompositingQuality]::HighQuality
                $taskGraphics.InterpolationMode = [Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
                $taskGraphics.SmoothingMode = [Drawing.Drawing2D.SmoothingMode]::HighQuality
                $taskGraphics.PixelOffsetMode = [Drawing.Drawing2D.PixelOffsetMode]::HighQuality
                if ($taskSpec.Format -eq 'jpg') { $taskGraphics.Clear([Drawing.Color]::White) }
                $taskAttributes.SetWrapMode([Drawing.Drawing2D.WrapMode]::TileFlipXY)
                $taskRectangle = New-Object Drawing.Rectangle(0,0,$taskWidth,$taskHeight)
                $taskGraphics.DrawImage($taskImage,$taskRectangle,0,0,$taskImage.Width,$taskImage.Height,[Drawing.GraphicsUnit]::Pixel,$taskAttributes)
                if ($taskSpec.Format -eq 'jpg') {
                    $taskParameters = New-Object Drawing.Imaging.EncoderParameters(1)
                    try {
                        $taskParameters.Param[0] = New-Object Drawing.Imaging.EncoderParameter([Drawing.Imaging.Encoder]::Quality,[long]$taskSpec.Quality)
                        $taskBitmap.Save($taskStream,$taskJpegEncoder,$taskParameters)
                    } finally { $taskParameters.Dispose() }
                } else {
                    $taskBitmap.Save($taskStream,[Drawing.Imaging.ImageFormat]::Png)
                }
                $taskBytes = $taskStream.ToArray()
                $taskHasher = [Security.Cryptography.SHA256]::Create()
                try { $taskHash = ([BitConverter]::ToString($taskHasher.ComputeHash($taskBytes))).Replace('-','').ToLowerInvariant().Substring(0,12) }
                finally { $taskHasher.Dispose() }
                $taskStem = [IO.Path]::GetFileNameWithoutExtension($taskSpec.Name)
                $taskName = "$taskStem-$taskWidth.$($taskSpec.Format)"
                [IO.File]::WriteAllBytes((Join-Path $taskOutputRoot $taskName),$taskBytes)
                $taskVariants += [ordered]@{ path = "/assets/images/$taskName"; width = $taskWidth; height = $taskHeight; bytes = $taskBytes.Length; version = $taskHash }
            } finally {
                $taskStream.Dispose()
                $taskAttributes.Dispose()
                $taskGraphics.Dispose()
                $taskBitmap.Dispose()
            }
        }
        $taskManifest += [ordered]@{
            source = "/assets/images/$($taskSpec.Name)"
            source_width = $taskImage.Width
            source_height = $taskImage.Height
            source_bytes = (Get-Item -LiteralPath $taskSourcePath).Length
            variants = $taskVariants
        }
    } finally { $taskImage.Dispose() }
}
$taskJson = ConvertTo-Json -InputObject $taskManifest -Depth 5
$taskDataRoot = Join-Path $taskStageRoot '_data'
[IO.Directory]::CreateDirectory($taskDataRoot) | Out-Null
[IO.File]::WriteAllText((Join-Path $taskDataRoot 'images.json'),$taskJson,[Text.UTF8Encoding]::new($false))
& $taskPython.Source (Join-Path $PSScriptRoot 'optimize_profile.py') --private-root $taskPrivateRoot --output-root $taskStageRoot
if ($LASTEXITCODE -ne 0) { throw 'Profile metadata cleanup failed. Existing published image data was not changed.' }

# Publish only after all derivatives and profile metadata have succeeded.
# Every file is replaced atomically before the single atomic manifest switch.
$taskCompleteManifestPath = Join-Path $taskDataRoot 'images.json'
$taskCompleteManifest = Get-Content -LiteralPath $taskCompleteManifestPath -Raw | ConvertFrom-Json
foreach ($taskRecord in $taskCompleteManifest) {
    foreach ($taskVariant in $taskRecord.variants) {
        $taskRelative = $taskVariant.path.TrimStart('/')
        $taskPrepared = Join-Path $taskStageRoot $taskRelative
        Publish-ImageFile (Join-Path $taskPublishRoot $taskRelative) ([IO.File]::ReadAllBytes($taskPrepared))
    }
}
Publish-ImageFile (Join-Path $taskPublishRoot '_data/images.json') ([IO.File]::ReadAllBytes($taskCompleteManifestPath))
Write-Output 'Updated responsive image data.'
} finally {
    # Delete only this invocation's staging directory, beneath the private audit root.
    $taskStageAbsolute = [IO.Path]::GetFullPath($taskStageRoot)
    $taskAuditPrefix = $taskAuditRoot.TrimEnd([IO.Path]::DirectorySeparatorChar) + [IO.Path]::DirectorySeparatorChar
    if (-not $taskStageAbsolute.StartsWith($taskAuditPrefix, [StringComparison]::OrdinalIgnoreCase)) {
        throw 'Refusing to clean a staging directory outside the private audit root.'
    }
    if ([IO.Directory]::Exists($taskStageAbsolute)) { [IO.Directory]::Delete($taskStageAbsolute, $true) }
}
