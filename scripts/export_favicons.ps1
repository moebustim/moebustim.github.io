# Export the selected M-shaped locality graph at the site's favicon sizes.
# The master and this script are excluded from the public Jekyll build.
# Run: powershell -NoProfile -ExecutionPolicy Bypass -File scripts/export_favicons.ps1
# That execution-policy override applies only to this export process.
# PrivateRoot overrides WEBSITE_PRIVATE_DIR; default: <repo>/privat.
# OutputRoot allows isolated checks. The private master is never rewritten.
param(
    [string]$PrivateRoot = $env:WEBSITE_PRIVATE_DIR,
    [string]$OutputRoot
)
$ErrorActionPreference = 'Stop'
$taskRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
if ([string]::IsNullOrWhiteSpace($PrivateRoot)) { $PrivateRoot = Join-Path $taskRoot 'privat' }
if ([string]::IsNullOrWhiteSpace($OutputRoot)) { $OutputRoot = $taskRoot }
$taskPrivateRoot = [IO.Path]::GetFullPath($PrivateRoot)
$taskOutputRoot = [IO.Path]::GetFullPath($OutputRoot)
$taskMasterPath = Join-Path $taskPrivateRoot 'scripts/favicon-master.png'
if (-not (Test-Path -LiteralPath $taskMasterPath -PathType Leaf)) {
    throw "Missing private favicon master: $taskMasterPath. Set -PrivateRoot or WEBSITE_PRIVATE_DIR. Jekyll builds do not need private inputs."
}
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System.Drawing;

public static class FaviconPalette {
    public static void Apply(Bitmap bitmap, Color[] palette) {
        for (int y = 0; y < bitmap.Height; y++) {
            for (int x = 0; x < bitmap.Width; x++) {
                Color pixel = bitmap.GetPixel(x, y);
                Color nearest = palette[0];
                int nearestDistance = int.MaxValue;
                foreach (Color color in palette) {
                    int r = pixel.R - color.R;
                    int g = pixel.G - color.G;
                    int b = pixel.B - color.B;
                    int distance = r * r + g * g + b * b;
                    if (distance < nearestDistance) {
                        nearest = color;
                        nearestDistance = distance;
                    }
                }
                bitmap.SetPixel(x, y, nearest);
            }
        }
    }
}
'@
$taskCss = [IO.File]::ReadAllText((Join-Path $taskRoot 'assets/css/style.css'))
$taskPalette = foreach ($taskVariable in @('color-sidebar-bg', 'color-primary', 'color-white')) {
    $taskMatch = [regex]::Match($taskCss, "--${taskVariable}:\s*(#[0-9a-fA-F]{3,6})\s*;")
    if (-not $taskMatch.Success) { throw "Missing CSS palette colour: $taskVariable" }
    [Drawing.ColorTranslator]::FromHtml($taskMatch.Groups[1].Value)
}
$taskSource = [Drawing.Image]::FromFile($taskMasterPath)
try { $taskMaster = New-Object Drawing.Bitmap($taskSource) }
finally { $taskSource.Dispose() }
try {
    if ($taskMaster.Width -ne $taskMaster.Height) { throw 'Favicon master must be square.' }
    # Flatten the master, then enforce the palette again after each resize.
    # No dithering or blended edge colours: every saved pixel uses the site palette.
    [FaviconPalette]::Apply($taskMaster, $taskPalette)
    $taskExports = @()
    foreach ($taskSize in @(16, 32, 512)) {
        $taskBitmap = New-Object Drawing.Bitmap($taskSize, $taskSize, [Drawing.Imaging.PixelFormat]::Format24bppRgb)
        $taskGraphics = [Drawing.Graphics]::FromImage($taskBitmap)
        $taskAttributes = New-Object Drawing.Imaging.ImageAttributes
        $taskStream = New-Object IO.MemoryStream
        try {
            $taskGraphics.Clear($taskPalette[0])
            $taskGraphics.CompositingQuality = [Drawing.Drawing2D.CompositingQuality]::HighQuality
            $taskGraphics.InterpolationMode = [Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
            $taskGraphics.PixelOffsetMode = [Drawing.Drawing2D.PixelOffsetMode]::HighQuality
            $taskAttributes.SetWrapMode([Drawing.Drawing2D.WrapMode]::TileFlipXY)
            $taskRectangle = New-Object Drawing.Rectangle(0, 0, $taskSize, $taskSize)
            $taskGraphics.DrawImage($taskMaster, $taskRectangle, 0, 0, $taskMaster.Width, $taskMaster.Height, [Drawing.GraphicsUnit]::Pixel, $taskAttributes)
            [FaviconPalette]::Apply($taskBitmap, $taskPalette)
            $taskDestination = Join-Path $taskOutputRoot "assets/images/favicon-${taskSize}x${taskSize}.png"
            $taskBitmap.Save($taskStream, [Drawing.Imaging.ImageFormat]::Png)
            $taskExports += @{ Destination = $taskDestination; Bytes = $taskStream.ToArray(); Size = $taskSize }
        } finally {
            $taskStream.Dispose()
            $taskAttributes.Dispose()
            $taskGraphics.Dispose()
            $taskBitmap.Dispose()
        }
    }
    # Prepare every size before replacing any public asset. Each replacement is atomic.
    [IO.Directory]::CreateDirectory((Join-Path $taskOutputRoot 'assets/images')) | Out-Null
    foreach ($taskExport in $taskExports) {
        $taskTemporary = Join-Path ([IO.Path]::GetDirectoryName($taskExport.Destination)) ('.favicon-' + [Guid]::NewGuid().ToString('N'))
        try {
            [IO.File]::WriteAllBytes($taskTemporary, $taskExport.Bytes)
            if ([IO.File]::Exists($taskExport.Destination)) {
                [IO.File]::Replace($taskTemporary, $taskExport.Destination, [NullString]::Value)
            } else {
                [IO.File]::Move($taskTemporary, $taskExport.Destination)
            }
            Write-Output "Exported favicon $($taskExport.Size)x$($taskExport.Size)."
        } finally {
            if ([IO.File]::Exists($taskTemporary)) { [IO.File]::Delete($taskTemporary) }
        }
    }
} finally { $taskMaster.Dispose() }
