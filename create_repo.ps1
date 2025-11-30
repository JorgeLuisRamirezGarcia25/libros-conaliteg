<#
create_repo.ps1
Inicializa un repo git local, hace commit inicial y (opcional) crea el repo en GitHub usando gh.
Uso:
  .\create_repo.ps1 -RepoName "libros-conaliteg" -Visibility "private"
Requisitos:
  - git instalado
  - gh (GitHub CLI) para crear el repo remoto (opcional)
#>

param(
    [Parameter(Mandatory=$true)]
    [string]$RepoName,
    [ValidateSet('public','private')]
    [string]$Visibility = 'private'
)

Write-Host "Inicializando git en: $(Get-Location)"
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error 'git no encontrado. Instala git antes de ejecutar este script.'
    exit 1
}

if (-not (Test-Path '.git')) {
    git init
    git add -A
    git commit -m 'chore: initial commit - repo skeleton'
    Write-Host 'Repo git inicializado y commit creado.'
} else {
    Write-Host '.git ya existe - omitiendo init.'
}

# Crear repo remoto con gh si está disponible
if (Get-Command gh -ErrorAction SilentlyContinue) {
    try {
        gh repo create $RepoName --$Visibility --source=. --remote=origin --push
        Write-Host "Repositorio remoto creado y empujado: $RepoName"
    } catch {
        Write-Warning "No fue posible crear/empujar el repo remoto con gh: $_"
    }
} else {
    Write-Host 'gh CLI no encontrado - si quieres crear un repo remoto, instala gh y ejecuta este script nuevamente.'
}

Write-Host 'Script finalizado. Puedes ahora ejecutar create_issues.ps1 para crear Issues desde backlog.csv.'