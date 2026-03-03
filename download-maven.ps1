$url = "https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/3.9.12/apache-maven-3.9.12-bin.zip"
$mavenHome = "$env:USERPROFILE\.m2\apache-maven-3.9.12"
$zipFile = "$env:USERPROFILE\.m2\maven-3.9.12-bin.zip"
$extractPath = "$env:USERPROFILE\.m2"

# Create directory if not exists
New-Item -ItemType Directory -Path "$env:USERPROFILE\.m2" -Force | Out-Null

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Tải Maven 3.9.12..." -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan

# Download Maven
if (!(Test-Path $mavenHome)) {
    Write-Host "Đang download Maven..."
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    (New-Object System.Net.WebClient).DownloadFile($url, $zipFile)
    
    Write-Host "Đang giải nén..."
    Expand-Archive -Path $zipFile -DestinationPath $extractPath -Force
    
    Write-Host "✅ Maven đã sẵn sàng!" -ForegroundColor Green
} else {
    Write-Host "Maven đã có sẵn" -ForegroundColor Green
}

# Verify
if (Test-Path "$mavenHome\bin\mvn.cmd") {
    Write-Host "✅ Maven bin folder OK" -ForegroundColor Green
} else {
    Write-Host "❌ Maven bin folder MISSING!" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Khởi động Spring Boot..." -ForegroundColor Cyan

# Add Maven to PATH
$env:PATH = "$mavenHome\bin;$env:PATH"
$env:JAVA_HOME = "C:\Program Files\Java\jdk-21.0.10"

# Start app
cd d:\laptrinhWeb1\buivanloi
& "$mavenHome\bin\mvn.cmd" spring-boot:run
