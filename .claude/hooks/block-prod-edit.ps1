$inputJson = [Console]::In.ReadToEnd()
if ($inputJson -match "appsettings\.Production\.json|\.env\.production") {
    [Console]::Error.WriteLine("Blocked: production config files cannot be edited by Claude Code.")
    exit 2
}
exit 0
