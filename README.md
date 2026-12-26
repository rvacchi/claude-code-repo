# MeuProjeto — Claude Code Skeleton (.NET Core & Python)

Abra esta pasta no **VS Code** para explorar a estrutura atualizada do Claude Code:

- `CLAUDE.md` (Project): regras enxutas com imports `@` de `.claude/conventions/`.
- `CLAUDE.local.md` (Local): notas pessoais ignoradas via `.gitignore`.
- `.claude/settings.json` + `.claude/hooks/`: hooks determinísticos `PreToolUse` (bloqueio com `exit 2`) e `PostToolUse` em PowerShell usando `$CLAUDE_PROJECT_DIR`.
- `.claude/skills/verify-refactor/`: skill de verificação (rodar testes, revisar o `git diff`, detectar testes enfraquecidos e reportar `PASS`/`FAIL` com evidências).
- `src/api/` contém a API ASP.NET Core e `src/py/` os exemplos Python.

Para executar a API a partir da raiz do repositório:

```powershell
dotnet run --project src/api/MeuProjeto.Api.csproj
```

Acesse `http://localhost:5000/health` (ou a URL exibida no console) para receber:

```json
{"status":"ok"}
```

O favicon é servido em `/favicon.ico`.
