Get-ChildItem -Filter *.html | ForEach-Object {
    $content = Get-Content $_.FullName -Raw -Encoding UTF8
    if ($content -match "2024 AGS - By") {
        $content = $content -replace "2024 AGS - By", "2026 AGS - By"
        [System.IO.File]::WriteAllText($_.FullName, $content, [System.Text.Encoding]::UTF8)
    }
}
Write-Host "Updated year to 2026."
