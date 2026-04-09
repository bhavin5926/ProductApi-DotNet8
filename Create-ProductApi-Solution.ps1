<#
.SYNOPSIS
    ProductApi Solution Generator for Windows
.DESCRIPTION
    This PowerShell script automatically creates the complete .NET 8 ProductApi solution
    with all files, folders, and configurations.
.NOTES
    Author: ProductAPI Team
    Version: 1.0.0
    Created: April 2026
#>

param(
    [string]$TargetPath = ".\ProductApi"
)

# Color output functions
function Write-Success { Write-Host $args -ForegroundColor Green }
function Write-Info { Write-Host $args -ForegroundColor Cyan }
function Write-Warning { Write-Host $args -ForegroundColor Yellow }

Write-Host "=============================================" -ForegroundColor Magenta
Write-Host "  ProductApi Solution Generator" -ForegroundColor Magenta
Write-Host "  .NET 8 RESTful API with Clean Architecture" -ForegroundColor Magenta
Write-Host "=============================================" -ForegroundColor Magenta
Write-Host ""

# Check if .NET 8 SDK is installed
Write-Info "Checking for .NET 8 SDK..."
try {
    $dotnetVersion = dotnet --version
    Write-Success "✓ .NET SDK found: $dotnetVersion"
} catch {
    Write-Warning "⚠ .NET 8 SDK not found!"
    Write-Host "Please install .NET 8 SDK from: https://dotnet.microsoft.com/download/dotnet/8.0"
    Read-Host "Press Enter to exit"
    exit 1
}

# Create root directory
Write-Info "`nCreating solution directory: $TargetPath"
New-Item -ItemType Directory -Path $TargetPath -Force | Out-Null
Set-Location $TargetPath

# Create directory structure
Write-Info "Creating directory structure..."
$directories = @(
    "src\Domain\Entities",
    "src\Domain\Exceptions",
    "src\Application\DTOs",
    "src\Application\Interfaces",
    "src\Application\Services",
    "src\Application\Validators",
    "src\Application\Mapping",
    "src\Infrastructure\Data\Configurations",
    "src\Infrastructure\Data\Repositories",
    "src\Infrastructure\Services",
    "src\API\Controllers",
    "src\API\Middleware",
    "src\API\Properties",
    "tests\API.Tests",
    "tests\Application.Tests",
    "tests\Infrastructure.Tests"
)

foreach ($dir in $directories) {
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
}
Write-Success "✓ Directory structure created"

Write-Host "`nGenerating files (this may take a moment)..." -ForegroundColor Cyan
Write-Host "Progress: " -NoNewline

$fileCount = 0
$totalFiles = 50  # Approximate

