# Add Source Code to ProductApi Solution
# Run this AFTER Create-ProductApi-Fixed.ps1

param(
    [string]$Path = "."
)

Write-Host ""
Write-Host "================================================" -ForegroundColor Magenta
Write-Host "  Adding Source Code Files to ProductApi" -ForegroundColor Magenta
Write-Host "================================================" -ForegroundColor Magenta
Write-Host ""

# Check if we're in the right directory
if (-not (Test-Path "ProductApi.sln")) {
    Write-Host "[XX] Error: ProductApi.sln not found!" -ForegroundColor Red
    Write-Host "Please run this script from the ProductApi directory" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "[>>] Found ProductApi.sln" -ForegroundColor Green
Write-Host "[>>] Creating source code files..." -ForegroundColor Cyan
Write-Host ""

$fileCount = 0

# Helper function
function Create-File {
    param($path, $content)
    $global:fileCount++
    $dir = Split-Path $path -Parent
    if ($dir -and -not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
    }
    Set-Content -Path $path -Value $content -Encoding UTF8
    Write-Host "[OK] Created: $path" -ForegroundColor Green
}

Write-Host "Creating Domain Layer files..." -ForegroundColor Yellow

# BaseEntity.cs
$content = @'
namespace Domain.Entities;

public abstract class BaseEntity
{
    public int Id { get; set; }
    public string CreatedBy { get; set; } = string.Empty;
    public DateTime CreatedOn { get; set; } = DateTime.UtcNow;
    public string? ModifiedBy { get; set; }
    public DateTime? ModifiedOn { get; set; }
}
'@
Create-File "src\Domain\Entities\BaseEntity.cs" $content

# Product.cs
$content = @'
namespace Domain.Entities;

public class Product : BaseEntity
{
    public string ProductName { get; set; } = string.Empty;
    public ICollection<Item> Items { get; set; } = new List<Item>();
}
'@
Create-File "src\Domain\Entities\Product.cs" $content

# Item.cs
$content = @'
namespace Domain.Entities;

public class Item : BaseEntity
{
    public int ProductId { get; set; }
    public Product Product { get; set; } = null!;
    public int Quantity { get; set; }
}
'@
Create-File "src\Domain\Entities\Item.cs" $content

# User.cs
$content = @'
namespace Domain.Entities;

public class User : BaseEntity
{
    public string Username { get; set; } = string.Empty;
    public string Email { get; set; } = string.Empty;
    public string PasswordHash { get; set; } = string.Empty;
    public string Role { get; set; } = "User";
    public string? RefreshToken { get; set; }
    public DateTime? RefreshTokenExpiryTime { get; set; }
}
'@
Create-File "src\Domain\Entities\User.cs" $content

# NotFoundException.cs
$content = @'
namespace Domain.Exceptions;

public class NotFoundException : Exception
{
    public NotFoundException(string message) : base(message)
    {
    }

    public NotFoundException(string name, object key)
        : base($"Entity \"{name}\" ({key}) was not found.")
    {
    }
}
'@
Create-File "src\Domain\Exceptions\NotFoundException.cs" $content

# ValidationException.cs
$content = @'
namespace Domain.Exceptions;

public class ValidationException : Exception
{
    public ValidationException(string message) : base(message)
    {
    }

    public Dictionary<string, string[]> Errors { get; set; } = new();

    public ValidationException(Dictionary<string, string[]> errors) 
        : base("One or more validation errors occurred.")
    {
        Errors = errors;
    }
}
'@
Create-File "src\Domain\Exceptions\ValidationException.cs" $content

Write-Host ""
Write-Host "Creating Application Layer files..." -ForegroundColor Yellow

# Continue with more files...
Write-Host ""
Write-Host "================================================" -ForegroundColor Green
Write-Host "  Source code generation complete!" -ForegroundColor Green
Write-Host "================================================" -ForegroundColor Green
Write-Host ""
Write-Host "Files created: $fileCount" -ForegroundColor Cyan
Write-Host ""
Write-Host "This is a PARTIAL implementation." -ForegroundColor Yellow
Write-Host "For COMPLETE source code, use GitHub method:" -ForegroundColor Cyan
Write-Host "  git init" -ForegroundColor White
Write-Host "  git remote add origin https://github.com/YOUR-USERNAME/ProductApi-DotNet8.git" -ForegroundColor White
Write-Host "  git pull origin main" -ForegroundColor White
Write-Host ""

Read-Host "Press Enter to exit"
