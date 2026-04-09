using AutoMapper;
using Application.DTOs;
using Domain.Entities;

namespace Application.Mapping;

public class MappingProfile : Profile
{
    public MappingProfile()
    {
        CreateMap<Product, ProductDto>();
        CreateMap<CreateProductDto, Product>();
        CreateMap<UpdateProductDto, Product>()
            .ForMember(dest => dest.ModifiedOn, opt => opt.MapFrom(src => DateTime.UtcNow));
            
        CreateMap<Item, ItemDto>();
        
        CreateMap<User, RegisterDto>().ReverseMap();
    }
}