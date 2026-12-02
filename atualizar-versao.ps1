# Troca consent.js?v=1.0.3 por consent.js?v=1.0.4 em todos os HTMLs de docs\
# Le e grava byte a byte (Latin-1 so como ponte), sem alterar acentos nem quebras de linha.
$enc = [System.Text.Encoding]::GetEncoding(28591)
$antigo = 'consent.js?v=1.0.3'
$novo = 'consent.js?v=1.0.4'
$total = 0

Get-ChildItem -Path "docs" -Recurse -Filter *.html | ForEach-Object {
  $txt = $enc.GetString([System.IO.File]::ReadAllBytes($_.FullName))
  if ($txt.Contains($antigo)) {
    $saida = $txt.Replace($antigo, $novo)
    [System.IO.File]::WriteAllBytes($_.FullName, $enc.GetBytes($saida))
    Write-Host ("Atualizado: " + $_.FullName)
    $total++
  }
}

Write-Host ""
Write-Host ("Total de arquivos atualizados: " + $total)
