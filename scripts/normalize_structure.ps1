# PowerShell script to normalize folder names and consolidate images (non-destructive)
$root = Split-Path -Parent $PSCommandPath
$root = Split-Path -Parent $root
Write-Host "Repository root: $root"

# Rename "all projects" -> "all-projects"
$old = Join-Path $root 'all projects'
$new = Join-Path $root 'all-projects'
if (Test-Path $old -PathType Container) {
    if (-not (Test-Path $new)) {
        Write-Host "Renaming 'all projects' -> 'all-projects' (copying contents)..."
        Copy-Item -Path (Join-Path $old '*') -Destination $new -Recurse -Force
        Write-Host "Copied. Original folder remains intact at: $old"
    } else {
        Write-Host "Target 'all-projects' already exists; skipping copy."
    }
} else {
    Write-Host "No 'all projects' folder found; skipping."
}

# Consolidate images: copy missing files from image/ into images/
$srcImg = Join-Path $root 'image'
$dstImg = Join-Path $root 'images'
if ((Test-Path $srcImg) -and (Test-Path $dstImg)) {
    Write-Host "Consolidating images from 'image/' to 'images/' (will not overwrite existing files)..."
    Get-ChildItem -Path $srcImg -File | ForEach-Object {
        $dest = Join-Path $dstImg $_.Name
        if (-not (Test-Path $dest)) {
            Copy-Item -Path $_.FullName -Destination $dest
            Write-Host "Copied: $($_.Name)"
        } else {
            Write-Host "Exists: $($_.Name) - skipping"
        }
    }
} else {
    Write-Host "One or both image folders missing; skipping image consolidation."
}

Write-Host "Normalization script finished. Review changes and remove originals manually when ready."