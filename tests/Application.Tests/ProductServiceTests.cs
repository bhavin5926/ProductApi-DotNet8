using Application.DTOs;
using Application.Interfaces;
using Application.Services;
using AutoMapper;
using Domain.Entities;
using Domain.Exceptions;
using Microsoft.Extensions.Logging;
using Moq;
using Xunit;

namespace Application.Tests.Services;

public class ProductServiceTests
{
    private readonly Mock<IUnitOfWork> _unitOfWorkMock;
    private readonly Mock<IMapper> _mapperMock;
    private readonly Mock<ILogger<ProductService>> _loggerMock;
    private readonly ProductService _productService;

    public ProductServiceTests()
    {
        _unitOfWorkMock = new Mock<IUnitOfWork>();
        _mapperMock = new Mock<IMapper>();
        _loggerMock = new Mock<ILogger<ProductService>>();
        _productService = new ProductService(_unitOfWorkMock.Object, _mapperMock.Object, _loggerMock.Object);
    }

    [Fact]
    public async Task GetProductByIdAsync_ExistingProduct_ReturnsProductDto()
    {
        // Arrange
        var productId = 1;
        var product = new Product { Id = productId, ProductName = "Test Product" };
        var productDto = new ProductDto { Id = productId, ProductName = "Test Product" };

        _unitOfWorkMock.Setup(u => u.Products.GetByIdAsync(productId))
            .ReturnsAsync(product);
        _mapperMock.Setup(m => m.Map<ProductDto>(product))
            .Returns(productDto);

        // Act
        var result = await _productService.GetProductByIdAsync(productId);

        // Assert
        Assert.NotNull(result);
        Assert.Equal(productId, result.Id);
        Assert.Equal("Test Product", result.ProductName);
    }

    [Fact]
    public async Task GetProductByIdAsync_NonExistingProduct_ThrowsNotFoundException()
    {
        // Arrange
        var productId = 999;
        _unitOfWorkMock.Setup(u => u.Products.GetByIdAsync(productId))
            .ReturnsAsync((Product?)null);

        // Act & Assert
        await Assert.ThrowsAsync<NotFoundException>(
            () => _productService.GetProductByIdAsync(productId));
    }

    [Fact]
    public async Task CreateProductAsync_ValidProduct_ReturnsCreatedProduct()
    {
        // Arrange
        var createDto = new CreateProductDto
        {
            ProductName = "New Product",
            CreatedBy = "TestUser"
        };
        var product = new Product { Id = 1, ProductName = "New Product" };
        var productDto = new ProductDto { Id = 1, ProductName = "New Product" };

        _mapperMock.Setup(m => m.Map<Product>(createDto))
            .Returns(product);
        _unitOfWorkMock.Setup(u => u.Products.AddAsync(It.IsAny<Product>()))
            .ReturnsAsync(product);
        _unitOfWorkMock.Setup(u => u.CompleteAsync())
            .ReturnsAsync(1);
        _mapperMock.Setup(m => m.Map<ProductDto>(product))
            .Returns(productDto);

        // Act
        var result = await _productService.CreateProductAsync(createDto);

        // Assert
        Assert.NotNull(result);
        Assert.Equal("New Product", result.ProductName);
        _unitOfWorkMock.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task DeleteProductAsync_ExistingProduct_ReturnsTrue()
    {
        // Arrange
        var productId = 1;
        var product = new Product { Id = productId, ProductName = "Test Product" };

        _unitOfWorkMock.Setup(u => u.Products.GetByIdAsync(productId))
            .ReturnsAsync(product);
        _unitOfWorkMock.Setup(u => u.Products.DeleteAsync(product))
            .Returns(Task.CompletedTask);
        _unitOfWorkMock.Setup(u => u.CompleteAsync())
            .ReturnsAsync(1);

        // Act
        var result = await _productService.DeleteProductAsync(productId);

        // Assert
        Assert.True(result);
        _unitOfWorkMock.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task DeleteProductAsync_NonExistingProduct_ThrowsNotFoundException()
    {
        // Arrange
        var productId = 999;
        _unitOfWorkMock.Setup(u => u.Products.GetByIdAsync(productId))
            .ReturnsAsync((Product?)null);

        // Act & Assert
        await Assert.ThrowsAsync<NotFoundException>(
            () => _productService.DeleteProductAsync(productId));
    }
}