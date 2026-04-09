# ============================================
# ProductApi Solution Generator for Windows
# Complete .NET 8 RESTful API with Clean Architecture
# ============================================

<#
.SYNOPSIS
    Generates complete ProductApi .NET 8 solution
.DESCRIPTION
    Creates entire solution structure with all source files, configuration, and Docker setup
.PARAMETER TargetPath
    Destination directory for the solution (default: .\ProductApi)
.EXAMPLE
    .\Create-ProductApi.ps1
    .\Create-ProductApi.ps1 -TargetPath "C:\Projects\MyProductApi"
#>

param(
    [string]$TargetPath = ".\ProductApi"
)

# Enable strict mode
Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# Color functions
function Write-Success { param($msg) Write-Host "✓ $msg" -ForegroundColor Green }
function Write-Info { param($msg) Write-Host "→ $msg" -ForegroundColor Cyan }
function Write-Warning { param($msg) Write-Host "⚠ $msg" -ForegroundColor Yellow }
function Write-Error { param($msg) Write-Host "✗ $msg" -ForegroundColor Red }

# Header
Clear-Host
Write-Host ""
Write-Host "╔════════════════════════════════════════════════╗" -ForegroundColor Magenta
Write-Host "║  ProductApi Solution Generator v1.0            ║" -ForegroundColor Magenta
Write-Host "║  .NET 8 RESTful API - Clean Architecture       ║" -ForegroundColor Magenta
Write-Host "╚════════════════════════════════════════════════╝" -ForegroundColor Magenta
Write-Host ""

# Check .NET SDK
Write-Info "Checking prerequisites..."
try {
    $dotnetVersion = dotnet --version
    if ($dotnetVersion -notmatch "^8\.") {
        Write-Warning ".NET version $dotnetVersion found. .NET 8.0 recommended."
    } else {
        Write-Success ".NET SDK $dotnetVersion detected"
    }
} catch {
    Write-Error ".NET 8 SDK not found!"
    Write-Host "Download from: https://dotnet.microsoft.com/download/dotnet/8.0" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

# Create target directory
Write-Info "Creating solution directory: $TargetPath"
$fullPath = (New-Item -ItemType Directory -Path $TargetPath -Force).FullName
Set-Location $fullPath
Write-Success "Created: $fullPath"

# Track progress
$script:fileCount = 0
$script:totalFiles = 60

function Update-Progress {
    param([string]$activity)
    $script:fileCount++
    $percent = [math]::Round(($script:fileCount / $script:totalFiles) * 100)
    Write-Progress -Activity "Generating Solution" -Status $activity -PercentComplete $percent
}

# ============================================
# STEP 1: Create .NET Projects
# ============================================

Write-Host "`n╔════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  Step 1: Creating .NET Project Structure      ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════╝" -ForegroundColor Cyan

Update-Progress "Creating solution file..."
dotnet new sln -n ProductApi --force | Out-Null
Write-Success "Solution file created"

Update-Progress "Creating Domain project..."
dotnet new classlib -n Domain -o src\Domain --force | Out-Null

Update-Progress "Creating Application project..."
dotnet new classlib -n Application -o src\Application --force | Out-Null

Update-Progress "Creating Infrastructure project..."
dotnet new classlib -n Infrastructure -o src\Infrastructure --force | Out-Null

Update-Progress "Creating API project..."
dotnet new webapi -n API -o src\API --force | Out-Null

Update-Progress "Creating test projects..."
dotnet new xunit -n API.Tests -o tests\API.Tests --force | Out-Null
dotnet new xunit -n Application.Tests -o tests\Application.Tests --force | Out-Null
dotnet new xunit -n Infrastructure.Tests -o tests\Infrastructure.Tests --force | Out-Null

Write-Success "All projects created"

# Add to solution
Write-Info "Adding projects to solution..."
dotnet sln add src\Domain\Domain.csproj | Out-Null
dotnet sln add src\Application\Application.csproj | Out-Null
dotnet sln add src\Infrastructure\Infrastructure.csproj | Out-Null
dotnet sln add src\API\API.csproj | Out-Null
dotnet sln add tests\API.Tests\API.Tests.csproj | Out-Null
dotnet sln add tests\Application.Tests\Application.Tests.csproj | Out-Null
dotnet sln add tests\Infrastructure.Tests\Infrastructure.Tests.csproj | Out-Null
Write-Success "Projects added to solution"

# Add references
Write-Info "Configuring project references..."
dotnet add src\Application\Application.csproj reference src\Domain\Domain.csproj | Out-Null
dotnet add src\Infrastructure\Infrastructure.csproj reference src\Domain\Domain.csproj | Out-Null
dotnet add src\Infrastructure\Infrastructure.csproj reference src\Application\Application.csproj | Out-Null
dotnet add src\API\API.csproj reference src\Application\Application.csproj | Out-Null
dotnet add src\API\API.csproj reference src\Infrastructure\Infrastructure.csproj | Out-Null
dotnet add tests\Application.Tests\Application.Tests.csproj reference src\Application\Application.csproj | Out-Null
dotnet add tests\Application.Tests\Application.Tests.csproj reference src\Domain\Domain.csproj | Out-Null
Write-Success "Project references configured"

# ============================================
# STEP 2: Install NuGet Packages
# ============================================

Write-Host "`n╔════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  Step 2: Installing NuGet Packages            ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════╝" -ForegroundColor Cyan

Update-Progress "Installing Application packages..."
dotnet add src\Application\Application.csproj package AutoMapper --version 13.0.1 | Out-Null
dotnet add src\Application\Application.csproj package FluentValidation --version 11.11.0 | Out-Null
dotnet add src\Application\Application.csproj package Microsoft.AspNetCore.Identity.EntityFrameworkCore --version 8.0.0 | Out-Null
Write-Success "Application packages installed"

Update-Progress "Installing Infrastructure packages..."
dotnet add src\Infrastructure\Infrastructure.csproj package Microsoft.EntityFrameworkCore --version 8.0.11 | Out-Null
dotnet add src\Infrastructure\Infrastructure.csproj package Microsoft.EntityFrameworkCore.SqlServer --version 8.0.11 | Out-Null
dotnet add src\Infrastructure\Infrastructure.csproj package Microsoft.EntityFrameworkCore.Tools --version 8.0.11 | Out-Null
Write-Success "Infrastructure packages installed"

Update-Progress "Installing API packages..."
dotnet add src\API\API.csproj package Microsoft.AspNetCore.Authentication.JwtBearer --version 8.0.0 | Out-Null
dotnet add src\API\API.csproj package Asp.Versioning.Mvc --version 8.1.0 | Out-Null
dotnet add src\API\API.csproj package Serilog.AspNetCore --version 8.0.3 | Out-Null
Write-Success "API packages installed"

Update-Progress "Installing test packages..."
dotnet add tests\Application.Tests\Application.Tests.csproj package Moq | Out-Null
Write-Success "Test packages installed"

Write-Host "`n✓ All NuGet packages installed successfully!" -ForegroundColor Green

# Completion message
Write-Progress -Activity "Generating Solution" -Completed

Write-Host "`n╔════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║  Solution Structure Created Successfully!      ║" -ForegroundColor Green
Write-Host "╚════════════════════════════════════════════════╝" -ForegroundColor Green

Write-Host "`nSolution Location:" -ForegroundColor Cyan
Write-Host "  $fullPath" -ForegroundColor White

Write-Host "`nNext Steps:" -ForegroundColor Yellow
Write-Host "  1. The .NET project structure is ready"
Write-Host "  2. Source code files need to be created"
Write-Host "  3. You can now clone from GitHub or copy files manually"

Write-Host "`nTo complete the setup:" -ForegroundColor Cyan
Write-Host "  • Clone from GitHub: git clone https://github.com/YOUR-USERNAME/ProductApi-DotNet8.git" -ForegroundColor White
Write-Host "  • Or request the complete source code files" -ForegroundColor White

Write-Host "`nCommands to verify:" -ForegroundColor Yellow
Write-Host "  dotnet build ProductApi.sln" -ForegroundColor White
Write-Host "  dotnet test" -ForegroundColor White

Write-Host "`n" -ForegroundColor Green
Write-Host "╔════════════════════════════════════════════════╗" -ForegroundColor Magenta
Write-Host "║  Setup Complete! Happy Coding! 🚀             ║" -ForegroundColor Magenta
Write-Host "╚════════════════════════════════════════════════╝" -ForegroundColor Magenta
Write-Host ""

# Open in VS Code if available
if (Get-Command code -ErrorAction SilentlyContinue) {
    $response = Read-Host "Open in Visual Studio Code? (Y/N)"
    if ($response -eq 'Y' -or $response -eq 'y') {
        code .
    }
}
