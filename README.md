# Product API - .NET 8 RESTful API Solution

A production-ready RESTful API built with .NET 8, implementing clean architecture principles for Product CRUD operations with JWT authentication.

## 📋 Table of Contents

- [Architecture](#architecture)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [API Documentation](#api-documentation)
- [Database Schema](#database-schema)
- [Authentication](#authentication)
- [Testing](#testing)
- [Docker Deployment](#docker-deployment)

## 🏗️ Architecture

This solution follows **Clean Architecture** principles with clear separation of concerns:

```
┌─────────────────────────────────────────────┐
│              API Layer                      │
│  (Controllers, Middleware, Configuration)   │
└────────────────┬────────────────────────────┘
                 │
┌────────────────▼────────────────────────────┐
│         Application Layer                   │
│   (Services, DTOs, Validators, Mapping)     │
└────────────────┬────────────────────────────┘
                 │
┌────────────────▼────────────────────────────┐
│         Infrastructure Layer                │
│  (EF Core, Repositories, Token Service)     │
└────────────────┬────────────────────────────┘
                 │
┌────────────────▼────────────────────────────┐
│           Domain Layer                      │
│    (Entities, Exceptions, Interfaces)       │
└─────────────────────────────────────────────┘
```

## ✨ Features

### Core Functionality
- ✅ **CRUD Operations** for Products with full validation
- ✅ **Item Management** linked to Products (one-to-many relationship)
- ✅ **Pagination Support** for efficient data retrieval
- ✅ **JWT Authentication** with refresh token rotation
- ✅ **Role-Based Authorization** (User/Admin roles)
- ✅ **Password Hashing** using ASP.NET Core Identity

### Technical Features
- ✅ **API Versioning** (v1 with URL segment routing)
- ✅ **Global Exception Handling** middleware
- ✅ **Structured Logging** with Serilog (Console + File)
- ✅ **Request/Response Logging** middleware
- ✅ **Repository Pattern** with generic implementation
- ✅ **Unit of Work** pattern with transaction support
- ✅ **FluentValidation** for request validation
- ✅ **AutoMapper** for object mapping
- ✅ **Swagger/OpenAPI** documentation with JWT support
- ✅ **Docker Support** with docker-compose
- ✅ **xUnit Tests** with Moq

## 🛠️ Tech Stack

| Component | Technology | Version |
|-----------|-----------|---------|
| **Framework** | .NET | 8.0 |
| **Language** | C# | 12.0 |
| **Web API** | ASP.NET Core | 8.0 |
| **Database** | SQL Server | 2022 |
| **ORM** | Entity Framework Core | 8.0.25 |
| **Authentication** | JWT Bearer | 8.0.25 |
| **API Versioning** | Asp.Versioning.Mvc | 8.1.1 |
| **Logging** | Serilog.AspNetCore | 8.0.3 |
| **Documentation** | Swashbuckle (Swagger) | 7.3.2 |
| **Validation** | FluentValidation | 12.1.1 |
| **Mapping** | AutoMapper | 16.1.1 |
| **Testing** | xUnit + Moq | Latest |
| **Containerization** | Docker + Docker Compose | Latest |

## 📁 Project Structure

```
ProductApi/
├── src/
│   ├── API/                          # Web API Layer
│   │   ├── Controllers/              # API Controllers (v1)
│   │   │   ├── ProductsController.cs
│   │   │   └── AuthController.cs
│   │   ├── Middleware/               # Custom Middleware
│   │   │   ├── ErrorHandlingMiddleware.cs
│   │   │   └── RequestLoggingMiddleware.cs
│   │   ├── Program.cs                # Application entry point
│   │   ├── appsettings.json          # Configuration
│   │   └── API.csproj
│   │
│   ├── Application/                  # Application Logic Layer
│   │   ├── DTOs/                     # Data Transfer Objects
│   │   ├── Interfaces/               # Service Interfaces
│   │   ├── Services/                 # Service Implementations
│   │   │   ├── ProductService.cs
│   │   │   └── AuthService.cs
│   │   ├── Validators/               # FluentValidation Rules
│   │   ├── Mapping/                  # AutoMapper Profiles
│   │   └── Application.csproj
│   │
│   ├── Domain/                       # Domain Layer
│   │   ├── Entities/                 # Domain Models
│   │   │   ├── BaseEntity.cs
│   │   │   ├── Product.cs
│   │   │   ├── Item.cs
│   │   │   └── User.cs
│   │   ├── Exceptions/               # Domain Exceptions
│   │   └── Domain.csproj
│   │
│   └── Infrastructure/               # Infrastructure Layer
│       ├── Data/                     # Data Access
│       │   ├── ApplicationDbContext.cs
│       │   ├── Configurations/       # EF Core Type Configs
│       │   ├── Repositories/         # Repository Pattern
│       │   ├── IUnitOfWork.cs
│       │   └── UnitOfWork.cs
│       ├── Services/                 # Infrastructure Services
│       │   └── TokenService.cs       # JWT Token Generation
│       └── Infrastructure.csproj
│
├── tests/
│   ├── API.Tests/                    # API Integration Tests
│   ├── Application.Tests/            # Unit Tests
│   │   └── ProductServiceTests.cs
│   └── Infrastructure.Tests/         # Repository Tests
│
├── Dockerfile                        # Docker configuration
├── docker-compose.yml                # Multi-container setup
├── ProductApi.sln                    # Solution file
└── README.md                         # This file
```

## 🚀 Getting Started

### Prerequisites

- [.NET 8 SDK](https://dotnet.microsoft.com/download/dotnet/8.0)
- [SQL Server 2022](https://www.microsoft.com/en-us/sql-server/sql-server-downloads) or Docker
- [Docker Desktop](https://www.docker.com/products/docker-desktop) (optional)

### Option 1: Run with Docker (Recommended)

```bash
# Clone the repository
git clone <your-repo-url>
cd ProductApi

# Start all services (API + SQL Server)
docker-compose up -d

# API will be available at http://localhost:5000
# Swagger UI at http://localhost:5000
```

### Option 2: Run Locally

```bash
# 1. Update connection string in appsettings.json
# Point to your local SQL Server instance

# 2. Restore dependencies
dotnet restore

# 3. Apply database migrations
cd src/API
dotnet ef database update --project ../Infrastructure/Infrastructure.csproj

# 4. Run the API
dotnet run --project src/API/API.csproj

# API will be available at https://localhost:5001 or http://localhost:5000
```

### Initial Setup

After starting the application:

1. **Access Swagger UI**: Navigate to `http://localhost:5000` (Docker) or `https://localhost:5001` (local)
2. **Register a user**: Use the `/api/v1/Auth/register` endpoint
3. **Login**: Use the `/api/v1/Auth/login` endpoint to get JWT token
4. **Authorize**: Click "Authorize" button in Swagger, enter `Bearer <your-token>`
5. **Test endpoints**: Try the Product CRUD operations

## 📚 API Documentation

### Base URL
- **Local**: `https://localhost:5001/api/v1`
- **Docker**: `http://localhost:5000/api/v1`

### Authentication Endpoints

#### Register
```http
POST /api/v1/Auth/register
Content-Type: application/json

{
  "username": "testuser",
  "email": "test@example.com",
  "password": "Password123"
}
```

#### Login
```http
POST /api/v1/Auth/login
Content-Type: application/json

{
  "username": "testuser",
  "password": "Password123"
}
```

**Response:**
```json
{
  "accessToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "refreshToken": "random-base64-string",
  "expiration": "2024-04-09T12:00:00Z",
  "username": "testuser",
  "role": "User"
}
```

#### Refresh Token
```http
POST /api/v1/Auth/refresh
Content-Type: application/json

{
  "accessToken": "expired-token",
  "refreshToken": "your-refresh-token"
}
```

### Product Endpoints

All product endpoints require authentication (`Authorization: Bearer <token>`)

#### Get All Products (Paginated)
```http
GET /api/v1/Products?pageNumber=1&pageSize=10
Authorization: Bearer <your-token>
```

#### Get Product by ID
```http
GET /api/v1/Products/{id}
Authorization: Bearer <your-token>
```

#### Create Product
```http
POST /api/v1/Products
Authorization: Bearer <your-token>
Content-Type: application/json

{
  "productName": "Laptop",
  "createdBy": "admin"
}
```

#### Update Product
```http
PUT /api/v1/Products/{id}
Authorization: Bearer <your-token>
Content-Type: application/json

{
  "productName": "Gaming Laptop",
  "modifiedBy": "admin"
}
```

#### Delete Product
```http
DELETE /api/v1/Products/{id}
Authorization: Bearer <your-token>
```

#### Get Product Items
```http
GET /api/v1/Products/{id}/items
Authorization: Bearer <your-token>
```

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

## 🔐 Authentication

### JWT Configuration

The API uses JWT Bearer authentication with the following configuration:

- **Access Token**: Short-lived (15 minutes)
- **Refresh Token**: Long-lived (7 days)
- **Algorithm**: HMAC-SHA256
- **Password Hashing**: ASP.NET Core Identity (PBKDF2)

### Security Features

✅ Token rotation on refresh  
✅ Refresh token stored securely in database  
✅ Password hashing with salt  
✅ Token expiration validation  
✅ Role-based authorization  

### Configuration (appsettings.json)

```json
{
  "Jwt": {
    "Key": "YourSuperSecretKeyForJWTTokenGeneration1234567890",
    "Issuer": "ProductAPI",
    "Audience": "ProductAPIUsers",
    "AccessTokenExpirationMinutes": "15",
    "RefreshTokenExpirationDays": "7"
  }
}
```

## 🧪 Testing

### Run Unit Tests

```bash
# Run all tests
dotnet test

# Run specific test project
dotnet test tests/Application.Tests/Application.Tests.csproj

# Run with coverage
dotnet test /p:CollectCoverage=true /p:CoverageReportFormat=opencover
```

### Test Structure

```
tests/
├── Application.Tests/
│   └── ProductServiceTests.cs        # Service layer tests
├── Infrastructure.Tests/
│   └── RepositoryTests.cs            # Data access tests
└── API.Tests/
    └── ProductsControllerTests.cs    # Integration tests
```

### Sample Test

```csharp
[Fact]
public async Task GetProductByIdAsync_ExistingProduct_ReturnsProductDto()
{
    // Arrange
    var productId = 1;
    var product = new Product { Id = productId, ProductName = "Test Product" };
    
    _unitOfWorkMock.Setup(u => u.Products.GetByIdAsync(productId))
        .ReturnsAsync(product);
    
    // Act
    var result = await _productService.GetProductByIdAsync(productId);
    
    // Assert
    Assert.NotNull(result);
    Assert.Equal(productId, result.Id);
}
```

## 🐳 Docker Deployment

### Production Deployment

```bash
# Build and start services
docker-compose up -d --build

# View logs
docker-compose logs -f api

# Stop services
docker-compose down

# Remove volumes (database data)
docker-compose down -v
```

### Docker Configuration

**Services:**
- **API**: ASP.NET Core application on port 5000
- **SQL Server**: Microsoft SQL Server 2022 on port 1433

**Volumes:**
- `sqlserver-data`: Persistent database storage

### Environment Variables

```yaml
# docker-compose.yml
environment:
  - ASPNETCORE_ENVIRONMENT=Production
  - ConnectionStrings__DefaultConnection=Server=sqlserver;Database=ProductApiDb;...
```

## 📊 Performance Optimizations

- ✅ **AsNoTracking()** for read-only queries
- ✅ **Pagination** to limit result sets
- ✅ **Database indexing** on foreign keys and usernames
- ✅ **Response compression** middleware
- ✅ **Async/await** throughout the application
- ✅ **Connection pooling** with EF Core

## 🔧 Configuration

### appsettings.json Structure

```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=...;Database=...;"
  },
  "Jwt": {
    "Key": "...",
    "Issuer": "...",
    "Audience": "..."
  },
  "Serilog": {
    "MinimumLevel": {
      "Default": "Information"
    }
  }
}
```

## 🛡️ Security Measures

✅ JWT authentication with short-lived tokens  
✅ Refresh token rotation  
✅ Password hashing (PBKDF2)  
✅ Input validation (FluentValidation)  
✅ SQL injection prevention (parameterized queries)  
✅ CORS configuration  
✅ HTTPS enforcement  
✅ Security headers  

## 📝 Logging

Logs are written to:
- **Console**: For development and Docker
- **Files**: `logs/api-YYYYMMDD.log` (30-day retention)

Log levels:
- **Information**: General application flow
- **Warning**: Validation errors, not found scenarios
- **Error**: Exceptions and failures

## 🚦 Error Handling

All exceptions are caught by global middleware and returned in a consistent format:

```json
{
  "statusCode": 404,
  "message": "Entity 'Product' (123) was not found.",
  "details": null,
  "errors": null
}
```

## 📖 API Versioning

Current version: **v1.0**

Versioning strategy: **URL Segment**
- `/api/v1/Products`
- `/api/v2/Products` (future)

## 🤝 Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License.

## 👥 Authors

- **Your Name** - Initial work

## 🙏 Acknowledgments

- Clean Architecture by Robert C. Martin
- ASP.NET Core team
- Entity Framework Core team
- Community contributors

---

**Built with ❤️ using .NET 8**
