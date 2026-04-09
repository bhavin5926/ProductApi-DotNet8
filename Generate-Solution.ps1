# ProductApi Complete Solution Generator
# Creates the entire .NET 8 solution on Windows

param([string]$Path = ".\ProductApi")

Write-Host "================================================" -ForegroundColor Cyan
Write-Host " ProductApi .NET 8 Solution Generator" -ForegroundColor Cyan  
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

# Create base directory
Write-Host "Creating solution at: $Path" -ForegroundColor Yellow
New-Item -ItemType Directory -Path $Path -Force | Out-Null
Set-Location $Path

# Check .NET SDK
Write-Host "Checking .NET 8 SDK..." -ForegroundColor Yellow
try {
    $version = dotnet --version
    Write-Host "✓ .NET SDK $version found" -ForegroundColor Green
} catch {
    Write-Host "✗ .NET 8 SDK not found. Please install from https://dotnet.microsoft.com/download/dotnet/8.0" -ForegroundColor Red
    exit 1
}

Write-Host "`nCreating solution structure..." -ForegroundColor Yellow

# Create solution
dotnet new sln -n ProductApi | Out-Null

# Create projects
dotnet new classlib -n Domain -o src/Domain | Out-Null
dotnet new classlib -n Application -o src/Application | Out-Null
dotnet new classlib -n Infrastructure -o src/Infrastructure | Out-Null
dotnet new webapi -n API -o src/API | Out-Null
dotnet new xunit -n API.Tests -o tests/API.Tests | Out-Null
dotnet new xunit -n Application.Tests -o tests/Application.Tests | Out-Null
dotnet new xunit -n Infrastructure.Tests -o tests/Infrastructure.Tests | Out-Null

Write-Host "✓ Projects created" -ForegroundColor Green

# Add projects to solution
dotnet sln add src/Domain/Domain.csproj | Out-Null
dotnet sln add src/Application/Application.csproj | Out-Null
dotnet sln add src/Infrastructure/Infrastructure.csproj | Out-Null
dotnet sln add src/API/API.csproj | Out-Null
dotnet sln add tests/API.Tests/API.Tests.csproj | Out-Null
dotnet sln add tests/Application.Tests/Application.Tests.csproj | Out-Null
dotnet sln add tests/Infrastructure.Tests/Infrastructure.Tests.csproj | Out-Null

Write-Host "✓ Projects added to solution" -ForegroundColor Green

# Add project references
dotnet add src/Application/Application.csproj reference src/Domain/Domain.csproj | Out-Null
dotnet add src/Infrastructure/Infrastructure.csproj reference src/Domain/Domain.csproj | Out-Null
dotnet add src/Infrastructure/Infrastructure.csproj reference src/Application/Application.csproj | Out-Null
dotnet add src/API/API.csproj reference src/Application/Application.csproj | Out-Null
dotnet add src/API/API.csproj reference src/Infrastructure/Infrastructure.csproj | Out-Null
dotnet add tests/Application.Tests/Application.Tests.csproj reference src/Application/Application.csproj | Out-Null
dotnet add tests/Application.Tests/Application.Tests.csproj reference src/Domain/Domain.csproj | Out-Null
dotnet add tests/Application.Tests/Application.Tests.csproj reference src/Infrastructure/Infrastructure.csproj | Out-Null

Write-Host "✓ Project references added" -ForegroundColor Green

Write-Host "`nInstalling NuGet packages..." -ForegroundColor Yellow

# Application packages
dotnet add src/Application/Application.csproj package AutoMapper | Out-Null
dotnet add src/Application/Application.csproj package AutoMapper.Extensions.Microsoft.DependencyInjection | Out-Null
dotnet add src/Application/Application.csproj package FluentValidation | Out-Null
dotnet add src/Application/Application.csproj package FluentValidation.DependencyInjectionExtensions | Out-Null
dotnet add src/Application/Application.csproj package Microsoft.AspNetCore.Identity.EntityFrameworkCore --version 8.* | Out-Null

# Infrastructure packages  
dotnet add src/Infrastructure/Infrastructure.csproj package Microsoft.EntityFrameworkCore --version 8.* | Out-Null
dotnet add src/Infrastructure/Infrastructure.csproj package Microsoft.EntityFrameworkCore.SqlServer --version 8.* | Out-Null
dotnet add src/Infrastructure/Infrastructure.csproj package Microsoft.EntityFrameworkCore.Tools --version 8.* | Out-Null
dotnet add src/Infrastructure/Infrastructure.csproj package Microsoft.EntityFrameworkCore.Design --version 8.* | Out-Null

# API packages
dotnet add src/API/API.csproj package Microsoft.AspNetCore.Authentication.JwtBearer --version 8.* | Out-Null
dotnet add src/API/API.csproj package Asp.Versioning.Mvc --version 8.* | Out-Null
dotnet add src/API/API.csproj package Serilog.AspNetCore --version 8.* | Out-Null
dotnet add src/API/API.csproj package Swashbuckle.AspNetCore --version 7.* | Out-Null
dotnet add src/API/API.csproj package FluentValidation.AspNetCore --version 11.* | Out-Null

# Test packages
dotnet add tests/Application.Tests/Application.Tests.csproj package Moq | Out-Null

Write-Host "✓ NuGet packages installed" -ForegroundColor Green

Write-Host "`nPackage installation complete!" -ForegroundColor Green
Write-Host "`nNext step: Download the file creation script..." -ForegroundColor Yellow
Write-Host "The source code files will be created in the next step." -ForegroundColor Yellow

Write-Host "`n================================================" -ForegroundColor Cyan
Write-Host "Solution structure created successfully!" -ForegroundColor Green
Write-Host "Location: $(Get-Location)" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan

