# 🎯 Method 1: PowerShell Script Generator

## Complete Step-by-Step Guide

This method uses a PowerShell script to automatically create the .NET 8 solution structure on your Windows machine.

---

## 📋 What You'll Get

✅ Complete .NET 8 project structure  
✅ All NuGet packages installed  
✅ Project references configured  
✅ Ready to add source code files  

---

## 🚀 **Quick Start (3 Simple Steps)**

### **Step 1: Download the PowerShell Script**

The script is located at: `/app/Create-ProductApi.ps1`

**Copy the entire content** of this file to your clipboard.

To view it, run:
```bash
cat /app/Create-ProductApi.ps1
```

### **Step 2: Save on Windows**

On your Windows machine:
1. Open **Notepad** or **VS Code**
2. Paste the script content
3. Save as: `Create-ProductApi.ps1`
   - Location: `D:\Scripts\Create-ProductApi.ps1` (or your preference)

### **Step 3: Run the Script**

Open **PowerShell** (Run as Administrator recommended):

```powershell
# Navigate to where you saved the script
cd D:\Scripts

# Allow script execution (first time only)
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

# Run the script
.\Create-ProductApi.ps1

# Or specify custom location
.\Create-ProductApi.ps1 -TargetPath "C:\Projects\MyProductApi"
```

---

## 📦 What the Script Does

The PowerShell script will automatically:

### **Phase 1: Project Creation** ⚙️
- ✅ Creates ProductApi.sln solution file
- ✅ Creates Domain project (classlib)
- ✅ Creates Application project (classlib)
- ✅ Creates Infrastructure project (classlib)
- ✅ Creates API project (webapi)
- ✅ Creates 3 test projects (xUnit)

### **Phase 2: Configuration** 🔧
- ✅ Adds all projects to solution
- ✅ Configures project references (Clean Architecture)
- ✅ Sets up dependency injection structure

### **Phase 3: NuGet Packages** 📚
- ✅ AutoMapper 13.0.1
- ✅ FluentValidation 11.11.0
- ✅ Entity Framework Core 8.0.11
- ✅ SQL Server provider 8.0.11
- ✅ JWT Authentication 8.0.0
- ✅ API Versioning 8.1.0
- ✅ Serilog 8.0.3
- ✅ Swagger/Swashbuckle
- ✅ Moq (for testing)

---

## 📂 **Generated Structure**

```
ProductApi/
├── ProductApi.sln
├── src/
│   ├── Domain/
│   │   └── Domain.csproj
│   ├── Application/
│   │   └── Application.csproj
│   ├── Infrastructure/
│   │   └── Infrastructure.csproj
│   └── API/
│       └── API.csproj
└── tests/
    ├── API.Tests/
    ├── Application.Tests/
    └── Infrastructure.Tests/
```

---

## 🔄 **After Running the Script**

The script creates the project structure and installs packages. 

### **To Get the Source Code Files:**

You have 2 options:

#### **Option A: Clone from GitHub (Recommended)**

If you've pushed to GitHub (Method 4):
```powershell
cd ProductApi
git init
git remote add origin https://github.com/YOUR-USERNAME/ProductApi-DotNet8.git
git pull origin main
```

#### **Option B: Copy Files Manually**

I can provide you with:
1. A second PowerShell script that creates all source files
2. Or individual file contents to copy

**Which do you prefer?**

---

## ✨ **Script Features**

### **Visual Feedback**
- ✅ Color-coded output (Green = Success, Red = Error, Yellow = Warning)
- ✅ Progress bar during generation
- ✅ Clear step-by-step information

### **Error Handling**
- ✅ Checks for .NET 8 SDK before starting
- ✅ Validates each step
- ✅ Shows helpful error messages

### **Smart Defaults**
- ✅ Creates in current directory by default
- ✅ Can specify custom target path
- ✅ Offers to open in VS Code if installed

---

## 🎯 **What to Do After Script Completes**

### **Verify Installation**

```powershell
cd ProductApi

# Check solution structure
dotnet sln list

# Try to build (will have some errors - normal, need source files)
dotnet restore

# View project structure
tree /F
```

### **Next Step: Add Source Code**

You need to add the actual C# source files. Options:

1. **Get from GitHub** (if you used Method 4)
   ```powershell
   git pull origin main
   ```

2. **Request second script** from me that creates all source files

3. **Copy files individually** from the GitHub repository

---

## 🐛 **Troubleshooting**

### **Issue: Script execution is disabled**

**Error**: "cannot be loaded because running scripts is disabled"

**Solution**:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### **Issue: .NET SDK not found**

**Error**: "dotnet : The term 'dotnet' is not recognized"

**Solution**:
1. Download .NET 8 SDK: https://dotnet.microsoft.com/download/dotnet/8.0
2. Install and restart PowerShell
3. Verify: `dotnet --version`

### **Issue: Package installation fails**

**Solution**:
```powershell
# Clear NuGet cache
dotnet nuget locals all --clear

# Retry package restoration
dotnet restore
```

### **Issue: Permission denied**

**Solution**:
- Run PowerShell as Administrator
- Or choose a directory where you have write permissions

---

## 📊 **Script Output Example**

```
╔════════════════════════════════════════════════╗
║  ProductApi Solution Generator v1.0            ║
║  .NET 8 RESTful API - Clean Architecture       ║
╚════════════════════════════════════════════════╝

→ Checking prerequisites...
✓ .NET SDK 8.0.419 detected
→ Creating solution directory: .\ProductApi
✓ Created: C:\Projects\ProductApi

╔════════════════════════════════════════════════╗
║  Step 1: Creating .NET Project Structure      ║
╚════════════════════════════════════════════════╝

✓ Solution file created
✓ All projects created
✓ Projects added to solution
✓ Project references configured

╔════════════════════════════════════════════════╗
║  Step 2: Installing NuGet Packages            ║
╚════════════════════════════════════════════════╝

✓ Application packages installed
✓ Infrastructure packages installed
✓ API packages installed
✓ Test packages installed

╔════════════════════════════════════════════════╗
║  Solution Structure Created Successfully!      ║
╚════════════════════════════════════════════════╝
```

---

## 🎓 **Advantages of This Method**

✅ **Automated**: No manual project creation  
✅ **Fast**: Completes in 2-3 minutes  
✅ **Reliable**: Consistent results every time  
✅ **Configurable**: Custom target path  
✅ **Visual**: Color-coded progress feedback  
✅ **Safe**: Validates .NET SDK before starting  

---

## 🔜 **Next: Get Source Code Files**

The script creates the project structure. To complete the solution:

### **Tell me what you prefer:**

1. **"Create second PowerShell script"** - I'll make a script that generates all .cs files
2. **"Use GitHub method"** - Combine with Method 4 to pull complete code
3. **"Show me key files"** - I'll show important files you can copy manually

---

## 📞 **Need Help?**

**To view the script content:**
```bash
cat /app/Create-ProductApi.ps1
```

**To copy to clipboard** (if using terminal that supports it):
```bash
cat /app/Create-ProductApi.ps1 | clip
```

---

## ✅ **Ready to Go!**

**Just:**
1. Copy `/app/Create-ProductApi.ps1` content
2. Save as `.ps1` file on Windows
3. Run in PowerShell
4. Get source code files (next step)

**Do you want me to create the second script for source code files?** 🎉
