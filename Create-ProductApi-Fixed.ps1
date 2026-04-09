# ============================================
# ProductApi Solution Generator for Windows
# Complete .NET 8 RESTful API with Clean Architecture
# ============================================

param(
    [string]$TargetPath = ".\ProductApi"
)

# Enable strict mode
Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# Color functions - NO UNICODE CHARACTERS
function Write-Success { param($msg) Write-Host "[OK] $msg" -ForegroundColor Green }
function Write-Info { param($msg) Write-Host "[>>] $msg" -ForegroundColor Cyan }
function Write-Warning { param($msg) Write-Host "[!!] $msg" -ForegroundColor Yellow }
function Write-Err { param($msg) Write-Host "[XX] $msg" -ForegroundColor Red }

# Header
Clear-Host
Write-Host ""
Write-Host "================================================" -ForegroundColor Magenta
Write-Host "  ProductApi Solution Generator v1.0" -ForegroundColor Magenta
Write-Host "  .NET 8 RESTful API - Clean Architecture" -ForegroundColor Magenta
Write-Host "================================================" -ForegroundColor Magenta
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
    Write-Err ".NET 8 SDK not found!"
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

Write-Host ""
Write-Host "================================================" -ForegroundColor Cyan
Write-Host "  Step 1: Creating .NET Project Structure" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan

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

Write-Host ""
Write-Host "================================================" -ForegroundColor Cyan
Write-Host "  Step 2: Installing NuGet Packages" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan

Write-Info "Installing Application packages..."
Update-Progress "Installing AutoMapper..."
dotnet add src\Application\Application.csproj package AutoMapper --version 13.0.1 | Out-Null
Update-Progress "Installing FluentValidation..."
dotnet add src\Application\Application.csproj package FluentValidation --version 11.11.0 | Out-Null
Update-Progress "Installing Identity..."
dotnet add src\Application\Application.csproj package Microsoft.AspNetCore.Identity.EntityFrameworkCore --version 8.0.0 | Out-Null
Write-Success "Application packages installed"

Write-Info "Installing Infrastructure packages..."
Update-Progress "Installing Entity Framework Core..."
dotnet add src\Infrastructure\Infrastructure.csproj package Microsoft.EntityFrameworkCore --version 8.0.11 | Out-Null
Update-Progress "Installing SQL Server provider..."
dotnet add src\Infrastructure\Infrastructure.csproj package Microsoft.EntityFrameworkCore.SqlServer --version 8.0.11 | Out-Null
Update-Progress "Installing EF Tools..."
dotnet add src\Infrastructure\Infrastructure.csproj package Microsoft.EntityFrameworkCore.Tools --version 8.0.11 | Out-Null
Write-Success "Infrastructure packages installed"

Write-Info "Installing API packages..."
Update-Progress "Installing JWT Authentication..."
dotnet add src\API\API.csproj package Microsoft.AspNetCore.Authentication.JwtBearer --version 8.0.0 | Out-Null
Update-Progress "Installing API Versioning..."
dotnet add src\API\API.csproj package Asp.Versioning.Mvc --version 8.1.0 | Out-Null
Update-Progress "Installing Serilog..."
dotnet add src\API\API.csproj package Serilog.AspNetCore --version 8.0.3 | Out-Null
Write-Success "API packages installed"

Write-Info "Installing test packages..."
Update-Progress "Installing Moq..."
dotnet add tests\Application.Tests\Application.Tests.csproj package Moq | Out-Null
Write-Success "Test packages installed"

Write-Host ""
Write-Host "[OK] All NuGet packages installed successfully!" -ForegroundColor Green

# Completion message
Write-Progress -Activity "Generating Solution" -Completed

Write-Host ""
Write-Host "================================================" -ForegroundColor Green
Write-Host "  Solution Structure Created Successfully!" -ForegroundColor Green
Write-Host "================================================" -ForegroundColor Green

Write-Host ""
Write-Host "Solution Location:" -ForegroundColor Cyan
Write-Host "  $fullPath" -ForegroundColor White

Write-Host ""
Write-Host "Project Structure:" -ForegroundColor Cyan
Write-Host "  [OK] Domain project" -ForegroundColor Green
Write-Host "  [OK] Application project" -ForegroundColor Green
Write-Host "  [OK] Infrastructure project" -ForegroundColor Green
Write-Host "  [OK] API project" -ForegroundColor Green
Write-Host "  [OK] 3 Test projects" -ForegroundColor Green

Write-Host ""
Write-Host "NuGet Packages Installed:" -ForegroundColor Cyan
Write-Host "  [OK] AutoMapper 13.0.1" -ForegroundColor Green
Write-Host "  [OK] FluentValidation 11.11.0" -ForegroundColor Green
Write-Host "  [OK] Entity Framework Core 8.0.11" -ForegroundColor Green
Write-Host "  [OK] JWT Authentication 8.0.0" -ForegroundColor Green
Write-Host "  [OK] API Versioning 8.1.0" -ForegroundColor Green
Write-Host "  [OK] Serilog 8.0.3" -ForegroundColor Green
Write-Host "  [OK] Moq (testing)" -ForegroundColor Green

Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host "  1. The .NET project structure is ready"
Write-Host "  2. Now you need to add the source code files"
Write-Host ""
Write-Host "To get the source code:" -ForegroundColor Cyan
Write-Host "  Option A: Clone from GitHub" -ForegroundColor White
Write-Host "    git init" -ForegroundColor Gray
Write-Host "    git remote add origin https://github.com/YOUR-USERNAME/ProductApi-DotNet8.git" -ForegroundColor Gray
Write-Host "    git pull origin main" -ForegroundColor Gray
Write-Host ""
Write-Host "  Option B: Request source code generator script" -ForegroundColor White
Write-Host "    Ask me to create the second script with all source files" -ForegroundColor Gray

Write-Host ""
Write-Host "Commands to verify:" -ForegroundColor Yellow
Write-Host "  dotnet sln list" -ForegroundColor White
Write-Host "  dotnet restore" -ForegroundColor White
Write-Host "  dotnet build" -ForegroundColor White

Write-Host ""
Write-Host "================================================" -ForegroundColor Magenta
Write-Host "  Setup Complete! Happy Coding!" -ForegroundColor Magenta
Write-Host "================================================" -ForegroundColor Magenta
Write-Host ""

# Ask to open in VS Code
if (Get-Command code -ErrorAction SilentlyContinue) {
    $response = Read-Host "Open in Visual Studio Code? (Y/N)"
    if ($response -eq 'Y' -or $response -eq 'y') {
        Write-Info "Opening in VS Code..."
        code .
    }
}

Write-Host ""
Write-Host "Press Enter to exit..." -ForegroundColor Gray
Read-Host
