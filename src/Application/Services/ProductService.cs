using AutoMapper;
using Application.DTOs;
using Application.Interfaces;
using Domain.Entities;
using Domain.Exceptions;
using Microsoft.Extensions.Logging;

namespace Application.Services;

public class ProductService : IProductService
{
    private readonly IUnitOfWork _unitOfWork;
    private readonly IMapper _mapper;
    private readonly ILogger<ProductService> _logger;

    public ProductService(IUnitOfWork unitOfWork, IMapper mapper, ILogger<ProductService> logger)
    {
        _unitOfWork = unitOfWork;
        _mapper = mapper;
        _logger = logger;
    }

    public async Task<PagedResult<ProductDto>> GetAllProductsAsync(int pageNumber, int pageSize)
    {
        _logger.LogInformation("Fetching products - Page: {PageNumber}, Size: {PageSize}", pageNumber, pageSize);
        
        var products = await _unitOfWork.Products.GetPagedAsync(pageNumber, pageSize);
        var totalCount = await _unitOfWork.Products.CountAsync();
        
        var productDtos = _mapper.Map<List<ProductDto>>(products);
        
        return new PagedResult<ProductDto>
        {
            Items = productDtos,
            TotalCount = totalCount,
            PageNumber = pageNumber,
            PageSize = pageSize
        };
    }

    public async Task<ProductDto?> GetProductByIdAsync(int id)
    {
        _logger.LogInformation("Fetching product with ID: {ProductId}", id);
        
        var product = await _unitOfWork.Products.GetByIdAsync(id);
        if (product == null)
        {
            _logger.LogWarning("Product with ID {ProductId} not found", id);
            throw new NotFoundException(nameof(Product), id);
        }
        
        return _mapper.Map<ProductDto>(product);
    }

    public async Task<ProductDto> CreateProductAsync(CreateProductDto createProductDto)
    {
        _logger.LogInformation("Creating new product: {ProductName}", createProductDto.ProductName);
        
        var product = _mapper.Map<Product>(createProductDto);
        product.CreatedOn = DateTime.UtcNow;
        
        await _unitOfWork.Products.AddAsync(product);
        await _unitOfWork.CompleteAsync();
        
        _logger.LogInformation("Product created successfully with ID: {ProductId}", product.Id);
        
        return _mapper.Map<ProductDto>(product);
    }

    public async Task<ProductDto> UpdateProductAsync(int id, UpdateProductDto updateProductDto)
    {
        _logger.LogInformation("Updating product with ID: {ProductId}", id);
        
        var product = await _unitOfWork.Products.GetByIdAsync(id);
        if (product == null)
        {
            _logger.LogWarning("Product with ID {ProductId} not found", id);
            throw new NotFoundException(nameof(Product), id);
        }
        
        product.ProductName = updateProductDto.ProductName;
        product.ModifiedBy = updateProductDto.ModifiedBy;
        product.ModifiedOn = DateTime.UtcNow;
        
        await _unitOfWork.Products.UpdateAsync(product);
        await _unitOfWork.CompleteAsync();
        
        _logger.LogInformation("Product with ID {ProductId} updated successfully", id);
        
        return _mapper.Map<ProductDto>(product);
    }

    public async Task<bool> DeleteProductAsync(int id)
    {
        _logger.LogInformation("Deleting product with ID: {ProductId}", id);
        
        var product = await _unitOfWork.Products.GetByIdAsync(id);
        if (product == null)
        {
            _logger.LogWarning("Product with ID {ProductId} not found", id);
            throw new NotFoundException(nameof(Product), id);
        }
        
        await _unitOfWork.Products.DeleteAsync(product);
        await _unitOfWork.CompleteAsync();
        
        _logger.LogInformation("Product with ID {ProductId} deleted successfully", id);
        
        return true;
    }

    public async Task<List<ItemDto>> GetProductItemsAsync(int productId)
    {
        _logger.LogInformation("Fetching items for product ID: {ProductId}", productId);
        
        var product = await _unitOfWork.Products.GetByIdAsync(productId);
        if (product == null)
        {
            _logger.LogWarning("Product with ID {ProductId} not found", productId);
            throw new NotFoundException(nameof(Product), productId);
        }
        
        var items = await _unitOfWork.Items.FindAsync(i => i.ProductId == productId);
        return _mapper.Map<List<ItemDto>>(items);
    }
}