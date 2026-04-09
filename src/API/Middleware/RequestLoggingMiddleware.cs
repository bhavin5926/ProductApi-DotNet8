namespace API.Middleware;

public class RequestLoggingMiddleware
{
    private readonly RequestDelegate _next;
    private readonly ILogger<RequestLoggingMiddleware> _logger;

    public RequestLoggingMiddleware(RequestDelegate next, ILogger<RequestLoggingMiddleware> logger)
    {
        _next = next;
        _logger = logger;
    }

    public async Task InvokeAsync(HttpContext context)
    {
        var requestPath = context.Request.Path;
        var requestMethod = context.Request.Method;
        var requestTime = DateTime.UtcNow;

        _logger.LogInformation(
            "Incoming request: {Method} {Path} at {Time}",
            requestMethod,
            requestPath,
            requestTime
        );

        await _next(context);

        var responseTime = DateTime.UtcNow;
        var duration = (responseTime - requestTime).TotalMilliseconds;

        _logger.LogInformation(
            "Completed request: {Method} {Path} - Status: {StatusCode} - Duration: {Duration}ms",
            requestMethod,
            requestPath,
            context.Response.StatusCode,
            duration
        );
    }
}