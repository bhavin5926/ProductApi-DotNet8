using Application.DTOs;
using Application.Interfaces;
using Domain.Entities;
using Domain.Exceptions;
using Microsoft.AspNetCore.Identity;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.Logging;

namespace Application.Services;

public class AuthService : IAuthService
{
    private readonly IUnitOfWork _unitOfWork;
    private readonly ITokenService _tokenService;
    private readonly IPasswordHasher<User> _passwordHasher;
    private readonly IConfiguration _configuration;
    private readonly ILogger<AuthService> _logger;

    public AuthService(
        IUnitOfWork unitOfWork,
        ITokenService tokenService,
        IPasswordHasher<User> passwordHasher,
        IConfiguration configuration,
        ILogger<AuthService> logger)
    {
        _unitOfWork = unitOfWork;
        _tokenService = tokenService;
        _passwordHasher = passwordHasher;
        _configuration = configuration;
        _logger = logger;
    }

    public async Task<AuthResponseDto> LoginAsync(LoginDto loginDto)
    {
        _logger.LogInformation("Login attempt for user: {Username}", loginDto.Username);
        
        var users = await _unitOfWork.Users.FindAsync(u => u.Username == loginDto.Username);
        var user = users.FirstOrDefault();
        
        if (user == null)
        {
            _logger.LogWarning("Login failed - User not found: {Username}", loginDto.Username);
            throw new ValidationException("Invalid username or password");
        }
        
        var result = _passwordHasher.VerifyHashedPassword(user, user.PasswordHash, loginDto.Password);
        if (result == PasswordVerificationResult.Failed)
        {
            _logger.LogWarning("Login failed - Invalid password for user: {Username}", loginDto.Username);
            throw new ValidationException("Invalid username or password");
        }
        
        var accessToken = _tokenService.GenerateAccessToken(user);
        var refreshToken = _tokenService.GenerateRefreshToken();
        
        user.RefreshToken = refreshToken;
        user.RefreshTokenExpiryTime = DateTime.UtcNow.AddDays(
            Convert.ToDouble(_configuration["Jwt:RefreshTokenExpirationDays"]));
        
        await _unitOfWork.Users.UpdateAsync(user);
        await _unitOfWork.CompleteAsync();
        
        _logger.LogInformation("Login successful for user: {Username}", loginDto.Username);
        
        return new AuthResponseDto
        {
            AccessToken = accessToken,
            RefreshToken = refreshToken,
            Expiration = DateTime.UtcNow.AddMinutes(Convert.ToDouble(_configuration["Jwt:AccessTokenExpirationMinutes"])),
            Username = user.Username,
            Role = user.Role
        };
    }

    public async Task<AuthResponseDto> RegisterAsync(RegisterDto registerDto)
    {
        _logger.LogInformation("Registration attempt for user: {Username}", registerDto.Username);
        
        var existingUsers = await _unitOfWork.Users.FindAsync(u => 
            u.Username == registerDto.Username || u.Email == registerDto.Email);
        
        if (existingUsers.Any())
        {
            _logger.LogWarning("Registration failed - User already exists: {Username}", registerDto.Username);
            throw new ValidationException("Username or email already exists");
        }
        
        var user = new User
        {
            Username = registerDto.Username,
            Email = registerDto.Email,
            Role = "User",
            CreatedBy = registerDto.Username,
            CreatedOn = DateTime.UtcNow
        };
        
        user.PasswordHash = _passwordHasher.HashPassword(user, registerDto.Password);
        
        await _unitOfWork.Users.AddAsync(user);
        await _unitOfWork.CompleteAsync();
        
        _logger.LogInformation("Registration successful for user: {Username}", registerDto.Username);
        
        var accessToken = _tokenService.GenerateAccessToken(user);
        var refreshToken = _tokenService.GenerateRefreshToken();
        
        user.RefreshToken = refreshToken;
        user.RefreshTokenExpiryTime = DateTime.UtcNow.AddDays(
            Convert.ToDouble(_configuration["Jwt:RefreshTokenExpirationDays"]));
        
        await _unitOfWork.Users.UpdateAsync(user);
        await _unitOfWork.CompleteAsync();
        
        return new AuthResponseDto
        {
            AccessToken = accessToken,
            RefreshToken = refreshToken,
            Expiration = DateTime.UtcNow.AddMinutes(Convert.ToDouble(_configuration["Jwt:AccessTokenExpirationMinutes"])),
            Username = user.Username,
            Role = user.Role
        };
    }

    public async Task<AuthResponseDto> RefreshTokenAsync(RefreshTokenDto refreshTokenDto)
    {
        _logger.LogInformation("Refresh token attempt");
        
        var principal = _tokenService.GetPrincipalFromExpiredToken(refreshTokenDto.AccessToken);
        var username = principal.Identity?.Name;
        
        if (string.IsNullOrEmpty(username))
        {
            _logger.LogWarning("Refresh token failed - Invalid token");
            throw new ValidationException("Invalid token");
        }
        
        var users = await _unitOfWork.Users.FindAsync(u => u.Username == username);
        var user = users.FirstOrDefault();
        
        if (user == null || user.RefreshToken != refreshTokenDto.RefreshToken || 
            user.RefreshTokenExpiryTime <= DateTime.UtcNow)
        {
            _logger.LogWarning("Refresh token failed - Invalid or expired token for user: {Username}", username);
            throw new ValidationException("Invalid or expired refresh token");
        }
        
        var newAccessToken = _tokenService.GenerateAccessToken(user);
        var newRefreshToken = _tokenService.GenerateRefreshToken();
        
        user.RefreshToken = newRefreshToken;
        user.RefreshTokenExpiryTime = DateTime.UtcNow.AddDays(
            Convert.ToDouble(_configuration["Jwt:RefreshTokenExpirationDays"]));
        
        await _unitOfWork.Users.UpdateAsync(user);
        await _unitOfWork.CompleteAsync();
        
        _logger.LogInformation("Token refreshed successfully for user: {Username}", username);
        
        return new AuthResponseDto
        {
            AccessToken = newAccessToken,
            RefreshToken = newRefreshToken,
            Expiration = DateTime.UtcNow.AddMinutes(Convert.ToDouble(_configuration["Jwt:AccessTokenExpirationMinutes"])),
            Username = user.Username,
            Role = user.Role
        };
    }

    public async Task<bool> RevokeTokenAsync(string username)
    {
        _logger.LogInformation("Token revocation for user: {Username}", username);
        
        var users = await _unitOfWork.Users.FindAsync(u => u.Username == username);
        var user = users.FirstOrDefault();
        
        if (user == null)
        {
            _logger.LogWarning("Token revocation failed - User not found: {Username}", username);
            return false;
        }
        
        user.RefreshToken = null;
        user.RefreshTokenExpiryTime = null;
        
        await _unitOfWork.Users.UpdateAsync(user);
        await _unitOfWork.CompleteAsync();
        
        _logger.LogInformation("Token revoked successfully for user: {Username}", username);
        
        return true;
    }
}