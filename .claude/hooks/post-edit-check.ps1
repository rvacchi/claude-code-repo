$inputJson = [Console]::In.ReadToEnd()
if ($inputJson -match "\.cs") {
    Write-Output "Hook check: run 'dotnet format' for C# edits."
}
elseif ($inputJson -match "\.py") {
    Write-Output "Hook check: run 'ruff check --fix .' for Python edits."
}
exit 0
