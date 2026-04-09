# Complete Solution Structure - ProductApi

## 📦 Archive Contents

This archive contains a complete, production-ready .NET 8 RESTful API solution following Clean Architecture principles.

## 📁 Complete File Structure

```
ProductApi/
│
├── ProductApi.sln                          # Solution file
├── README.md                               # Comprehensive documentation
├── Dockerfile                              # Docker container configuration
├── docker-compose.yml                      # Multi-container orchestration
├── .dockerignore                           # Docker build exclusions
├── .gitignore                              # Git exclusions
│
├── src/                                    # Source code
│   ├── Domain/                             # Domain Layer (Core business logic)
│   │   ├── Domain.csproj
│   │   ├── Entities/
│   │   │   ├── BaseEntity.cs              # Base entity with audit fields
│   │   │   ├── Product.cs                 # Product entity
│   │   │   ├── Item.cs                    # Item entity (FK to Product)
│   │   │   └── User.cs                    # User entity for authentication
│   │   └── Exceptions/
│   │       ├── NotFoundException.cs        # Custom not found exception
│   │       └── ValidationException.cs      # Custom validation exception
│   │
│   ├── Application/                        # Application Layer (Business logic)
│   │   ├── Application.csproj
│   │   ├── DTOs/
│   │   │   ├── ProductDto.cs              # Product data transfer object
│   │   │   ├── CreateProductDto.cs         # Create product DTO
│   │   │   ├── UpdateProductDto.cs         # Update product DTO
│   │   │   ├── ItemDto.cs                 # Item data transfer object
│   │   │   ├── LoginDto.cs                # Login credentials DTO
│   │   │   ├── RegisterDto.cs             # Registration DTO
│   │   │   ├── AuthResponseDto.cs         # Authentication response DTO
│   │   │   ├── RefreshTokenDto.cs         # Refresh token DTO
│   │   │   └── PagedResult.cs             # Generic pagination result
│   │   ├── Interfaces/
│   │   │   ├── IProductService.cs         # Product service interface
│   │   │   ├── IAuthService.cs            # Auth service interface
│   │   │   ├── ITokenService.cs           # Token service interface
│   │   │   ├── IUnitOfWork.cs             # Unit of Work interface
│   │   │   └── IRepository.cs             # Generic repository interface
│   │   ├── Services/
│   │   │   ├── ProductService.cs          # Product service implementation
│   │   │   └── AuthService.cs             # Auth service implementation
│   │   ├── Validators/
│   │   │   ├── CreateProductDtoValidator.cs    # FluentValidation for create
│   │   │   ├── UpdateProductDtoValidator.cs    # FluentValidation for update
│   │   │   ├── LoginDtoValidator.cs            # FluentValidation for login
│   │   │   └── RegisterDtoValidator.cs         # FluentValidation for register
│   │   └── Mapping/
│   │       └── MappingProfile.cs          # AutoMapper configuration
│   │
│   ├── Infrastructure/                     # Infrastructure Layer (Data access)
│   │   ├── Infrastructure.csproj
│   │   ├── Data/
│   │   │   ├── ApplicationDbContext.cs     # EF Core DbContext
│   │   │   ├── IUnitOfWork.cs             # (Compatibility file)
│   │   │   ├── UnitOfWork.cs              # Unit of Work implementation
│   │   │   ├── Configurations/
│   │   │   │   ├── ProductConfiguration.cs     # EF Core Product config
│   │   │   │   ├── ItemConfiguration.cs        # EF Core Item config
│   │   │   │   └── UserConfiguration.cs        # EF Core User config
│   │   │   └── Repositories/
│   │   │       └── Repository.cs          # Generic repository implementation
│   │   └── Services/
│   │       └── TokenService.cs            # JWT token service
│   │
│   └── API/                                # API Layer (Presentation)
│       ├── API.csproj
│       ├── Program.cs                      # Application entry point & config
│       ├── appsettings.json                # Configuration settings
│       ├── appsettings.Development.json    # Development settings
│       ├── Controllers/
│       │   ├── ProductsController.cs       # Product CRUD endpoints (v1)
│       │   └── AuthController.cs          # Authentication endpoints (v1)
│       └── Middleware/
│           ├── ErrorHandlingMiddleware.cs  # Global exception handling
│           └── RequestLoggingMiddleware.cs # HTTP request/response logging
│
└── tests/                                  # Test Projects
    ├── API.Tests/
    │   ├── API.Tests.csproj
    │   └── UnitTest1.cs
    ├── Application.Tests/
    │   ├── Application.Tests.csproj
    │   └── ProductServiceTests.cs          # Product service unit tests
    └── Infrastructure.Tests/
        ├── Infrastructure.Tests.csproj
        └── UnitTest1.cs
```

## 📊 File Statistics

- **Total Projects**: 7 (4 source + 3 test)
- **Total C# Files**: 40+
- **Configuration Files**: 5
- **Docker Files**: 3
- **Documentation Files**: 2

## 🔧 Technologies Used

| Component | Technology | Version |
|-----------|-----------|---------|
| Framework | .NET | 8.0 |
| Web API | ASP.NET Core | 8.0 |
| Database | SQL Server | 2022 |
| ORM | Entity Framework Core | 8.0.25 |
| Authentication | JWT Bearer | 8.0.25 |
| API Versioning | Asp.Versioning.Mvc | 8.1.1 |
| Logging | Serilog.AspNetCore | 8.0.3 |
| Documentation | Swashbuckle (Swagger) | 7.3.2 |
| Validation | FluentValidation | 11.11.0 |
| Mapping | AutoMapper | 16.1.1 |
| Testing | xUnit + Moq | Latest |
| Containerization | Docker + Docker Compose | Latest |

## 🚀 Quick Start

### Prerequisites
- .NET 8 SDK
- Docker Desktop (for containerized deployment)
- SQL Server 2022 (for local deployment)

### Option 1: Run with Docker (Recommended)

1. **Extract the archive**:
   ```bash
   tar -xzf ProductApi-Solution.tar.gz
   cd ProductApi
   ```

2. **Start all services**:
   ```bash
   docker-compose up -d
   ```

3. **Access the API**:
   - Swagger UI: http://localhost:5000
   - API Base URL: http://localhost:5000/api/v1

### Option 2: Run Locally

1. **Extract the archive**:
   ```bash
   tar -xzf ProductApi-Solution.tar.gz
   cd ProductApi
   ```

2. **Restore dependencies**:
   ```bash
   dotnet restore
   ```

3. **Update connection string** in `src/API/appsettings.json`:
   ```json
   "ConnectionStrings": {
     "DefaultConnection": "Server=localhost;Database=ProductApiDb;..."
   }
   ```

4. **Run the API**:
   ```bash
   dotnet run --project src/API/API.csproj
   ```

5. **Access the API**:
   - Swagger UI: https://localhost:5001
   - HTTP: http://localhost:5000

## 📝 First Steps After Deployment

1. **Register a new user**:
   ```bash
   POST /api/v1/Auth/register
   {
     "username": "admin",
     "email": "admin@example.com",
     "password": "Admin@123"
   }
   ```

2. **Login to get JWT token**:
   ```bash
   POST /api/v1/Auth/login
   {
     "username": "admin",
     "password": "Admin@123"
   }
   ```

3. **Use the token** in Swagger:
   - Click "Authorize" button
   - Enter: `Bearer <your-access-token>`
   - Click "Authorize"

4. **Test Product endpoints**:
   - Create, read, update, delete products
   - All operations require authentication

## 🔑 Key Features

✅ Complete CRUD operations for Products  
✅ JWT authentication with refresh tokens  
✅ Password hashing (ASP.NET Core Identity)  
✅ Repository + Unit of Work pattern  
✅ Global exception handling  
✅ Request/response logging  
✅ API versioning (v1)  
✅ Swagger/OpenAPI documentation  
✅ Docker containerization  
✅ Clean architecture  
✅ Input validation (FluentValidation)  
✅ AutoMapper for DTOs  
✅ Structured logging (Serilog)  
✅ xUnit unit tests with Moq  

## 📖 API Endpoints

### Authentication (No Auth Required)
- `POST /api/v1/Auth/register` - Register new user
- `POST /api/v1/Auth/login` - Login and get tokens
- `POST /api/v1/Auth/refresh` - Refresh access token

### Authentication (Auth Required)
- `POST /api/v1/Auth/revoke` - Revoke refresh token

### Products (Auth Required)
- `GET /api/v1/Products?pageNumber=1&pageSize=10` - Get all products (paginated)
- `GET /api/v1/Products/{id}` - Get product by ID
- `POST /api/v1/Products` - Create new product
- `PUT /api/v1/Products/{id}` - Update product
- `DELETE /api/v1/Products/{id}` - Delete product
- `GET /api/v1/Products/{id}/items` - Get product items

## 🗄️ Database Schema

### Product Table
```sql
CREATE TABLE Product (
    Id INT PRIMARY KEY IDENTITY(1,1),
    ProductName NVARCHAR(255) NOT NULL,
    CreatedBy NVARCHAR(100) NOT NULL,
    CreatedOn DATETIME NOT NULL,
    ModifiedBy NVARCHAR(100) NULL,
    ModifiedOn DATETIME NULL
);
```

### Item Table
```sql
CREATE TABLE Item (
    Id INT PRIMARY KEY IDENTITY(1,1),
    ProductId INT NOT NULL FOREIGN KEY REFERENCES Product(Id),
    Quantity INT NOT NULL,
    CreatedBy NVARCHAR(100) NOT NULL,
    CreatedOn DATETIME NOT NULL,
    ModifiedBy NVARCHAR(100) NULL,
    ModifiedOn DATETIME NULL
);
```

### User Table
```sql
CREATE TABLE User (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Username NVARCHAR(100) NOT NULL UNIQUE,
    Email NVARCHAR(255) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(MAX) NOT NULL,
    Role NVARCHAR(50) NOT NULL,
    RefreshToken NVARCHAR(MAX) NULL,
    RefreshTokenExpiryTime DATETIME NULL,
    CreatedBy NVARCHAR(100) NOT NULL,
    CreatedOn DATETIME NOT NULL
);
```

## 🧪 Running Tests

```bash
# Run all tests
dotnet test

# Run specific test project
dotnet test tests/Application.Tests/Application.Tests.csproj

# Run with detailed output
dotnet test --verbosity detailed
```

## 🔒 Security Features

✅ JWT Bearer authentication  
✅ Refresh token rotation  
✅ Password hashing (PBKDF2)  
✅ Input validation on all endpoints  
✅ Global exception handling  
✅ CORS configuration  
✅ HTTPS enforcement  
✅ Structured logging  

## 📊 Build & Run

```bash
# Build solution
dotnet build ProductApi.sln

# Clean solution
dotnet clean ProductApi.sln

# Restore NuGet packages
dotnet restore ProductApi.sln

# Run API project
dotnet run --project src/API/API.csproj

# Build Docker image
docker build -t productapi:latest .

# Run with docker-compose
docker-compose up -d

# View logs
docker-compose logs -f api

# Stop services
docker-compose down
```

## 🌐 Environment Configuration

### JWT Settings (appsettings.json)
```json
"Jwt": {
  "Key": "YourSuperSecretKeyForJWTTokenGeneration1234567890",
  "Issuer": "ProductAPI",
  "Audience": "ProductAPIUsers",
  "AccessTokenExpirationMinutes": "15",
  "RefreshTokenExpirationDays": "7"
}
```

### Connection Strings
- **Docker**: `Server=sqlserver;Database=ProductApiDb;...`
- **Local**: `Server=localhost,1433;Database=ProductApiDb;...`

## 📚 Additional Resources

- **README.md**: Comprehensive documentation with examples
- **Swagger UI**: Interactive API documentation at root URL
- **Source Code**: Clean, well-documented code with XML comments

## 🤝 Support

For issues or questions:
1. Check the comprehensive README.md
2. Review Swagger documentation
3. Examine log files in `logs/` directory
4. Check Docker logs: `docker-compose logs`

## 📄 License

MIT License - Free to use and modify

---

**Built with ❤️ using .NET 8 and Clean Architecture principles**

**Version**: 1.0.0  
**Date**: April 2026  
**Status**: Production Ready ✅
