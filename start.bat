@echo off
setlocal enabledelayedexpansion

cd /d "%~dp0"

set "JAVA_HOME=C:\Program Files\Java\jdk-21.0.10"
set "MAVEN_HOME=C:\maven-3.9.12"
set "PATH=%MAVEN_HOME%\bin;%PATH%"

if not exist "!JAVA_HOME!\bin\java.exe" (
    echo Cài đặt Java không được tìm thấy tại: !JAVA_HOME!
    exit /b 1
)

if not exist "!MAVEN_HOME!\bin\mvn.cmd" (
    echo Maven không được tìm thấy tại: !MAVEN_HOME!
    echo Hãy chạy download-maven.ps1 trước
    exit /b 1
)

echo.
echo ========================================
echo   Khởi Động Ứng Dụng Quản Lý Sinh Viên
echo ========================================
echo Java Home: !JAVA_HOME!
echo Maven Home: !MAVEN_HOME!
echo.

call mvn spring-boot:run

endlocal
