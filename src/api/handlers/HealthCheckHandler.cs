namespace MeuProjeto.Api.Handlers;

public static class HealthCheckHandler
{
    public static object Handle() => new { status = "ok" };
}
