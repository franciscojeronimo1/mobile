# Atualiza o catálogo local a partir do free-exercise-db (dist/exercises.json).
$dest = Join-Path $PSScriptRoot ".." "assets" "data" "exercise_catalog.json"
$uri = "https://raw.githubusercontent.com/yuhonas/free-exercise-db/main/dist/exercises.json"
Invoke-WebRequest -Uri $uri -OutFile $dest -UseBasicParsing
Write-Host "Gravado: $dest"
