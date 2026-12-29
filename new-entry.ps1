param(
  [Parameter(Mandatory=$true)][ValidateSet("lemmata","vl")][string]$Section,
  [Parameter(Mandatory=$true)][ValidateSet("RU","EN","FR","ES")][string]$Lang,
  [Parameter(Mandatory=$true)][string]$Slug,
  [Parameter(Mandatory=$true)][string]$Title,
  [string]$Date = (Get-Date -Format "yyyy-MM-dd")
)

$dt = [datetime]::ParseExact($Date, "yyyy-MM-dd", $null)
$disp = $dt.ToString("dd-MM-yyyy")
$utf8 = New-Object System.Text.UTF8Encoding $false

if ($Section -eq "lemmata") {
  $dir = "content\lemmata"
  $label = "LEMMATA"
  $targets = @(
    @{ Path = "content\index.md"; Href = "./lemmata/$Date-$Slug" },
    @{ Path = "content\lemmata\index.md"; Href = "./$Date-$Slug" }
  )
} else {
  $dir = "content\variae-lectiones"
  $label = "VARIAE LECTIONES"
  $targets = @(
    @{ Path = "content\variae-lectiones\index.md"; Href = "./$Date-$Slug" }
  )
}

$file = Join-Path $dir "$Date-$Slug.md"
$body = @("---", "title: $Title", "date: $Date", "lang: $Lang", "section: $label", "---", "", "")
[System.IO.File]::WriteAllLines($file, $body, $utf8)

foreach ($t in $targets) {
  $li = "  <li data-lang=""$Lang"">$disp | <strong>$Lang</strong> | [$label] | <a href=""$($t.Href)"">$Title</a></li>"
  $lines = [System.Collections.Generic.List[string]]([System.IO.File]::ReadAllLines($t.Path, $utf8))
  $pos = $lines.FindIndex({ param($x) $x -match '<ul class="scholia-stream"' })
  if ($pos -ge 0) {
    $lines.Insert($pos + 1, $li)
    [System.IO.File]::WriteAllLines($t.Path, $lines, $utf8)
  }
}

Write-Host "Created: $file"
