using MeuProjeto.Api.Handlers;

var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.UseStaticFiles();
app.MapGet("/health", HealthCheckHandler.Handle);

app.Run();
