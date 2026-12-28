param(
  [Parameter(Mandatory=$true)][ValidateSet("lemmata","vl")][string]$Section,
  [Parameter(Mandatory=$true)][ValidateSet("RU","EN","FR","ES")][string]$Lang,
  [Parameter(Mandatory=$true)][string]$Slug,
  [Parameter(Mandatory=$true)][string]$Title,
  [string]$Date = (Get-Date -Format "yyyy-MM-dd")
)

$dt = [datetime]::ParseExact($Date, "yyyy-MM-dd", $null)
$disp = $dt.ToString("dd-MM-yyyy")

if ($Section -eq "lemmata") {
  $dir = "content\lemmata"
  $index = "content\index.md"
  $label = "LEMMATA"
  $href = "./lemmata/$Date-$Slug"
} else {
  $dir = "content\variae-lectiones"
  $index = "content\variae-lectiones\index.md"
  $label = "VARIAE LECTIONES"
  $href = "./$Date-$Slug"
}

$file = Join-Path $dir "$Date-$Slug.md"
$utf8 = New-Object System.Text.UTF8Encoding $false
$body = @("---", "title: $Title", "date: $Date", "lang: $Lang", "section: $label", "---", "", "")
[System.IO.File]::WriteAllLines($file, $body, $utf8)

$li = "  <li data-lang=""$Lang"">$disp | <strong>$Lang</strong> | [$label] | <a href=""$href"">$Title</a></li>"
$lines = [System.Collections.Generic.List[string]]([System.IO.File]::ReadAllLines($index, $utf8))
$pos = $lines.FindIndex({ param($x) $x -match '<ul class="scholia-stream"' })
if ($pos -ge 0) {
  $lines.Insert($pos + 1, $li)
  [System.IO.File]::WriteAllLines($index, $lines, $utf8)
}

Write-Host "Created: $file"
