# Define the output file and create the Build directory if it doesn't exist
$outputDirectory = "Build"
$outputFile = "$outputDirectory/wiki.md"

if (-not (Test-Path -Path $outputDirectory)) {
    New-Item -ItemType Directory -Path $outputDirectory
}

# Get all .md files in the directory
$markdownFiles = Get-ChildItem -Path . -Filter *.md | Sort-Object Name

# Ensure Home.md is the first file
$homeFile = $markdownFiles | Where-Object { $_.Name -eq "Home.md" }
# Ensure AI-Instructions.md is the last file
$aiInstructionsFile = $markdownFiles | Where-Object { $_.Name -eq "AI-Instructions.md" }
$otherFiles = $markdownFiles | Where-Object { $_.Name -ne "Home.md" -and $_.Name -ne "AI-Instructions.md" }

# Initialize the output file
Set-Content -Path $outputFile -Value ""

# Function to append file content with heading if necessary
function AppendFileContent {
    param (
        [string]$filePath
    )
    $fileNameWithoutExtension = [System.IO.Path]::GetFileNameWithoutExtension($filePath)
    $heading = $fileNameWithoutExtension -replace "-", " "
    
    # Read the first line to check if it is an H1 heading
    $firstLine = Get-Content -Path $filePath -TotalCount 1
    $addHeading = $firstLine -notmatch "^# "

    # Read the entire file content
    $content = Get-Content -Path $filePath
    
    if ($addHeading) {
        Add-Content -Path $outputFile -Value "# $heading`n"
    }
    
    Add-Content -Path $outputFile -Value $content
    Add-Content -Path $outputFile -Value "`n"
}

# Process Home.md first
if ($homeFile) {
    AppendFileContent -filePath $homeFile.FullName
}

# Process the rest of the markdown files
foreach ($file in $otherFiles) {
    AppendFileContent -filePath $file.FullName
}

# Process AI-Instructions.md last
if ($aiInstructionsFile) {
    AppendFileContent -filePath $aiInstructionsFile.FullName
}

Write-Host "Markdown files have been concatenated into $outputFile"
