cls

# reseni stejnyho problemu pomoci pipeline
# mozna se do toho v budoucnu pustim, uvidim jeste, tohohle jsem si uzil zatim dost..

Remove-Variable cesta,files, kopie ,item, item_2 -ErrorAction SilentlyContinue

$cesta = "R:\obrazky\"
$files = @()

dir $cesta*.jpg

# 1. Načte ZIP soubory a seřadí je od nejnovějšího vytvořeného po nejstarší
#$files += Get-ChildItem -Path $cesta -Filter "*.jpg" -File | Sort-Object -Property CreationTime -Descending
# ^^^ tohle je blby Creation time

#$files += Get-ChildItem -Path $cesta -Filter "*.jpg" -File | Sort-Object -Property LastWriteTime
$files += Get-ChildItem -Path $cesta -Filter "*.jpg" -File | Sort-Object -Property LastWriteTime -Descending
foreach ($item in $files) { Write-Host -ForegroundColor Cyan $item }

# 2. Přeskočí úplně první (nejnovější) soubor a všechny ostatní smaže
#$files | Select-Object -Skip 1 | Remove-Item -Force
#$files | Select-Object -Skip 1 #| Remove-Item -Force

$kopie = $files.Clone() | Select-Object -Skip 1 | Remove-Item -Force # vymaze vsechno krome -Skip 1
#$kopie = $files.Clone() | Select-Object -Skip 1

foreach ($item_2 in $kopie) { Write-Host -ForegroundColor Yellow smazu - $item_2 }
#echo $kopie
dir $cesta*.jpg
