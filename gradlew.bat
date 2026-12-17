@echo off
setlocal
set GRADLE_VERSION=8.13
set CACHE_ROOT=%USERPROFILE%\.gradle\xo-bootstrap
set GRADLE_DIR=%CACHE_ROOT%\gradle-%GRADLE_VERSION
set ARCHIVE=%CACHE_ROOT%\gradle-%GRADLE_VERSION%-bin.zip
if not exist "%GRADLE_DIR%\bin\gradle.bat" (
  if not exist "%CACHE_ROOT%" mkdir "%CACHE_ROOT%"
  echo Downloading Gradle %GRADLE_VERSION%...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; Invoke-WebRequest -Uri 'https://services.gradle.org/distributions/gradle-%GRADLE_VERSION%-bin.zip' -OutFile '%ARCHIVE%'; Expand-Archive -LiteralPath '%ARCHIVE%' -DestinationPath '%CACHE_ROOT%' -Force; Remove-Item -LiteralPath '%ARCHIVE%' -Force"
  if errorlevel 1 exit /b 1
)
call "%GRADLE_DIR%\bin\gradle.bat" %*
exit /b %ERRORLEVEL%
