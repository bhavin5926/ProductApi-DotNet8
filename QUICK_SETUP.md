# 🚀 Quick Setup Guide - ProductApi

## Step-by-Step Instructions

### 📦 Step 1: Extract the Solution

```bash
# Extract the archive
tar -xzf ProductApi-Solution.tar.gz

# Navigate to the solution directory
cd ProductApi

# Verify structure
ls -la
```

You should see:
- ProductApi.sln
- README.md
- Dockerfile
- docker-compose.yml
- src/ directory
- tests/ directory

---

## 🐳 OPTION A: Docker Deployment (Easiest)

### Prerequisites
- Docker Desktop installed and running

### Step 2: Start Services

```bash
# Start SQL Server and API containers
docker-compose up -d

# Check if containers are running
docker ps

# View logs
docker-compose logs -f
```

### Step 3: Access the API

Open your browser and navigate to:
- **Swagger UI**: http://localhost:5000
- **API**: http://localhost:5000/api/v1

### Step 4: Test the API

1. **Register a new user** (in Swagger UI):
   - Click on `POST /api/v1/Auth/register`
   - Click "Try it out"
   - Enter:
     ```json
     {
       "username": "testuser",
       "email": "test@example.com",
       "password": "Test@123"
     }
     ```
   - Click "Execute"
   - Copy the `accessToken` from response

2. **Authorize in Swagger**:
   - Click the "Authorize" button (🔒) at the top
   - Enter: `Bearer YOUR_ACCESS_TOKEN`
   - Click "Authorize"

3. **Create a Product**:
   - Go to `POST /api/v1/Products`
   - Click "Try it out"
   - Enter:
     ```json
     {
       "productName": "Laptop",
       "createdBy": "testuser"
     }
     ```
   - Click "Execute"

4. **Get All Products**:
   - Go to `GET /api/v1/Products`
   - Click "Try it out"
   - Click "Execute"

### Step 5: Stop Services

```bash
# Stop all containers
docker-compose down

# Stop and remove volumes (database data)
docker-compose down -v
```

---

## 💻 OPTION B: Local Development

### Prerequisites
- .NET 8 SDK installed
- SQL Server 2022 running locally
- Visual Studio 2022 / VS Code / Rider (optional)

### Step 2: Configure Database

1. **Start SQL Server** (if not running)

2. **Update connection string** in `src/API/appsettings.Development.json`:
   ```json
   {
     "ConnectionStrings": {
       "DefaultConnection": "Server=localhost,1433;Database=ProductApiDb;User Id=sa;Password=YOUR_PASSWORD;TrustServerCertificate=True;MultipleActiveResultSets=true"
     }
   }
   ```

### Step 3: Restore Dependencies

```bash
# Restore all NuGet packages
dotnet restore ProductApi.sln
```

### Step 4: Create Database

```bash
# Navigate to API project
cd src/API

# Install EF Core tools (if not already installed)
dotnet tool install --global dotnet-ef

# Create initial migration
dotnet ef migrations add InitialCreate --project ../Infrastructure/Infrastructure.csproj --startup-project API.csproj

# Apply migration to create database
dotnet ef database update --project ../Infrastructure/Infrastructure.csproj --startup-project API.csproj
```

### Step 5: Run the API

```bash
# From src/API directory
dotnet run

# Or from solution root
dotnet run --project src/API/API.csproj
```

### Step 6: Access the API

Open your browser and navigate to:
- **Swagger UI**: https://localhost:5001 (or http://localhost:5000)
- **API**: https://localhost:5001/api/v1

### Step 7: Test the API

Follow the same testing steps as Docker deployment (Step 4)

---

## 🧪 Running Tests

```bash
# Run all tests
dotnet test

# Run with detailed output
dotnet test --verbosity detailed

# Run specific test project
dotnet test tests/Application.Tests/Application.Tests.csproj
```

---

## 🔍 Troubleshooting

### Issue: Docker containers won't start

**Solution**:
```bash
# Check if ports are already in use
netstat -an | grep 5000
netstat -an | grep 1433

# Stop other containers using these ports
docker ps
docker stop <container_id>

# Restart docker-compose
docker-compose down
docker-compose up -d
```

### Issue: Database connection fails

**Solution**:
```bash
# Check SQL Server is running
docker ps | grep sqlserver

# Check connection string in appsettings.json
cat src/API/appsettings.json

# Wait for SQL Server to be ready (takes ~30 seconds)
docker-compose logs sqlserver
```

### Issue: Build errors

**Solution**:
```bash
# Clean and rebuild
dotnet clean
dotnet restore
dotnet build
```

### Issue: Missing EF Core tools

**Solution**:
```bash
# Install EF Core tools globally
dotnet tool install --global dotnet-ef

# Or update if already installed
dotnet tool update --global dotnet-ef
```

### Issue: JWT token expired

**Solution**:
- Tokens expire after 15 minutes
- Use the refresh token endpoint:
  ```
  POST /api/v1/Auth/refresh
  {
    "accessToken": "expired_token",
    "refreshToken": "your_refresh_token"
  }
  ```

---

## 📊 Verify Installation

### Check 1: Solution builds successfully
```bash
dotnet build ProductApi.sln
# Should show: Build succeeded. 0 Error(s)
```

### Check 2: All projects compile
```bash
dotnet build src/Domain/Domain.csproj
dotnet build src/Application/Application.csproj
dotnet build src/Infrastructure/Infrastructure.csproj
dotnet build src/API/API.csproj
# All should succeed
```

### Check 3: Tests run
```bash
dotnet test tests/Application.Tests/Application.Tests.csproj
# Should show: Passed!
```

### Check 4: Docker containers are healthy
```bash
docker-compose ps
# Status should be "Up" and "healthy"
```

---

## 🎯 Next Steps After Setup

1. **Explore Swagger UI**: All endpoints are documented with examples
2. **Review README.md**: Comprehensive documentation
3. **Check logs**: `logs/` directory or `docker-compose logs`
4. **Customize**: Modify JWT settings, connection strings, etc.
5. **Add features**: Extend with your own business logic

---

## 📝 Common Commands Cheat Sheet

### Docker Commands
```bash
docker-compose up -d              # Start services
docker-compose down               # Stop services
docker-compose logs -f api        # View API logs
docker-compose logs -f sqlserver  # View DB logs
docker-compose restart api        # Restart API
docker ps                         # List running containers
docker-compose build              # Rebuild containers
```

### .NET Commands
```bash
dotnet build                      # Build solution
dotnet run --project src/API      # Run API
dotnet test                       # Run tests
dotnet clean                      # Clean build artifacts
dotnet restore                    # Restore packages
```

### EF Core Commands
```bash
dotnet ef migrations add <Name>       # Create migration
dotnet ef database update             # Apply migrations
dotnet ef migrations list             # List migrations
dotnet ef database drop               # Drop database
```

---

## 🔑 Default Configuration

### JWT Settings
- **Access Token Expiration**: 15 minutes
- **Refresh Token Expiration**: 7 days
- **Algorithm**: HMAC-SHA256

### Database
- **Server**: localhost (local) / sqlserver (Docker)
- **Port**: 1433
- **Database**: ProductApiDb
- **User**: sa
- **Password**: YourStrong@Passw0rd (Docker default)

### API
- **HTTP Port**: 5000
- **HTTPS Port**: 5001 (local only)
- **Base URL**: /api/v1
- **Swagger**: / (root)

---

## ✅ Success Checklist

- [ ] Archive extracted successfully
- [ ] Solution builds without errors
- [ ] Docker containers running (if using Docker)
- [ ] Database connection working
- [ ] Swagger UI accessible
- [ ] User registration works
- [ ] Login returns JWT token
- [ ] Product CRUD operations work
- [ ] Tests pass
- [ ] Logs are being written

---

## 📞 Support Resources

1. **README.md**: Detailed documentation
2. **SOLUTION_STRUCTURE.md**: Complete file structure
3. **Swagger UI**: Interactive API documentation
4. **Log Files**: Check `logs/api-YYYYMMDD.log`
5. **Docker Logs**: `docker-compose logs -f`

---

**Setup Complete! 🎉**

Your .NET 8 RESTful API is now ready to use!

Visit **http://localhost:5000** to start exploring the API.
