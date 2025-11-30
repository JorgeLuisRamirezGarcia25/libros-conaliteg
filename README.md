Proyecto: Libros Conaliteg — Catálogo histórico

Objetivo
- Repositorio inicial para desarrollar la solución que indexa y permite descargar libros del catálogo histórico de Conaliteg (MVP).

Contenido creado automáticamente
- `backlog.csv` — backlog priorizado (issues para GitHub/Jira).
- `backlog.md` — backlog en formato legible Markdown.
- `create_repo.ps1` — script PowerShell para inicializar git, crear repo en GitHub (requiere `gh`) y empujar commit inicial.
- `create_issues.ps1` — script PowerShell que usa `gh` para crear Issues desde `backlog.csv`.
- `.gitignore` — plantilla para Java/Spring/Node.

Requisitos previos (local)
- `git` instalado.
- `gh` (GitHub CLI) instalado y autenticado (`gh auth login`).
- PowerShell (Windows) — ejecutar los scripts desde la carpeta del repo.

Instrucciones rápidas
1) Abrir PowerShell en esta carpeta:

```powershell
cd "c:\Users\Usuario\OneDrive\Documentos\programming projects\Golang\Libros Conaliteg\repo"
```

2) Inicializar repo local y crear repo en GitHub (opcional):

```powershell
# Opcional: crea el repo en GH y sube el commit inicial
.\create_repo.ps1 -RepoName "libros-conaliteg" -Visibility "private"
```

3) Crear Issues en GitHub a partir del backlog (requiere repo remoto ya creado):

```powershell
# Requiere que el repo remoto exista y que estés autenticado en gh
.\create_issues.ps1 -Owner "tu-usuario" -Repo "libros-conaliteg"
```

Notas
- Los scripts no se ejecutan automáticamente; revisa su contenido antes de correrlos.
- Si no quieres usar GitHub/`gh`, puedes importar `backlog.csv` manualmente en Jira o copiar `backlog.md`.

Si quieres que yo ejecute los scripts aquí, autoriza ejecutar comandos y dame el repositorio `owner/repo` y permiso para correr `gh` en tu entorno. Si prefieres que modifique el contenido del backlog (idioma, etiquetas), dime y lo actualizo.