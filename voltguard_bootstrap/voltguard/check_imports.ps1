$ErrorActionPreference = "Stop"

$libPath = Join-Path $PSScriptRoot "lib"
$dartFiles = Get-ChildItem -Path $libPath -Filter "*.dart" -Recurse

$brokenImports = @()

foreach ($file in $dartFiles) {
    $content = Get-Content $file.FullName
    $dir = Split-Path $file.FullName
    foreach ($line in $content) {
        if ($line -match "^import\s+['""]([^'""]+)['""]") {
            $importPath = $matches[1]
            # Ignore package: and dart: imports
            if ($importPath -notmatch "^(package|dart):") {
                # Resolve relative path
                $resolvedPath = Resolve-Path (Join-Path $dir $importPath) -ErrorAction SilentlyContinue
                if (-not $resolvedPath) {
                    $brokenImports += [PSCustomObject]@{
                        File = $file.FullName
                        Import = $importPath
                    }
                }
            }
        }
    }
}

if ($brokenImports.Count -gt 0) {
    Write-Host "Broken Imports Found:"
    foreach ($broken in $brokenImports) {
        Write-Host "File: $($broken.File)"
        Write-Host "Import: $($broken.Import)"
        Write-Host "---"
    }
} else {
    Write-Host "No broken relative imports found."
}
