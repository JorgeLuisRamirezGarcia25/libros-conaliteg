<#
create_issues.ps1
Lee backlog.csv y crea Issues en GitHub usando `gh issue create`.
Uso:
  .\create_issues.ps1 -Owner "tu-usuario" -Repo "nombre-repo"
Requisitos:
  - gh (GitHub CLI) instalado y autenticado (`gh auth login`).
  - Estar en una shell PowerShell con permisos.
#>
param(
    [Parameter(Mandatory=$true)]
    [string]$Owner,
    [Parameter(Mandatory=$true)]
    [string]$Repo,
    [string]$CsvPath = "backlog.csv"
)

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    Write-Error "gh CLI no encontrado. Instala y autentica: https://cli.github.com/"
    exit 1
}

if (-not (Test-Path $CsvPath)) {
    Write-Error "No se encontró $CsvPath"
    exit 1
}

$rows = Import-Csv -Path $CsvPath
foreach ($r in $rows) {
    $title = $r.title
    $body = $r.body
    $labels = $r.labels -split ";" | ForEach-Object { $_.Trim() }
    $estimate = $r.estimate

    $issueBody = """
$body

**Estimate:** $estimate SP
"""

    Write-Host "Creando issue: $title"
    $labelArgs = $labels -join ","
    gh issue create --repo "$Owner/$Repo" --title "$title" --body "$issueBody" --label $labelArgs
}

Write-Host "Creación de issues finalizada."