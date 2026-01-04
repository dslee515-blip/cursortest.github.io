$desktopPath = "C:\Users\dslee\OneDrive\바탕 화면"
Set-Location $desktopPath

# Create folders
$folders = @("프로그램 바로가기", "문서", "프로그램")
foreach ($folder in $folders) {
    if (-not (Test-Path $folder)) {
        New-Item -ItemType Directory -Name $folder | Out-Null
        Write-Host "Created folder: $folder"
    }
}

# Move shortcut files (.lnk)
$shortcuts = Get-ChildItem -Filter "*.lnk"
foreach ($file in $shortcuts) {
    Move-Item -Path $file.FullName -Destination "프로그램 바로가기\$($file.Name)" -Force
    Write-Host "Moved shortcut: $($file.Name)"
}

# Move document files (.hwp, .pdf)
$documents = Get-ChildItem -Filter "*.hwp", "*.pdf"
foreach ($file in $documents) {
    Move-Item -Path $file.FullName -Destination "문서\$($file.Name)" -Force
    Write-Host "Moved document: $($file.Name)"
}

# Move program files (.exe, .cfg)
$programs = Get-ChildItem -Filter "*.exe", "*.cfg"
foreach ($file in $programs) {
    Move-Item -Path $file.FullName -Destination "프로그램\$($file.Name)" -Force
    Write-Host "Moved program: $($file.Name)"
}

Write-Host "`n정리 완료!"



