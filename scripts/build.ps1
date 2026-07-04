$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot

if (Get-Command bash -ErrorAction SilentlyContinue) {
    Push-Location $root
    try {
        bash -lc './scripts/build.sh'
        exit $LASTEXITCODE
    }
    finally {
        Pop-Location
    }
}

throw 'bash was not found. Install Git Bash or run from WSL.'
