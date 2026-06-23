@echo off
setlocal

:: Check if either argument is missing
if "%~1" == "" goto usage
if "%~2" == "" goto usage

set NEW_PKG=%~1
set NEW_NAME=%~2

echo Starting rename process...
echo New package name: %NEW_PKG%
echo New app display name: %NEW_NAME%
echo ----------------------------------------

powershell -NoProfile -ExecutionPolicy Bypass -Command "& { param($newPkg, $newName); function Replace-In-File($Search, $Replace, $File) { if (Test-Path $File) { (Get-Content -Path $File -Raw) -replace $Search, $Replace | Set-Content -Path $File -NoNewline; Write-Host ('  [Done] Updated ' + $File); } }; Write-Host ('Replacing package name occurrences of ''flutter_boilerplate'' with ''' + $newPkg + '''...'); Replace-In-File 'flutter_boilerplate' $newPkg 'pubspec.yaml'; Write-Host 'Updating package imports in .dart files...'; Get-ChildItem -Path . -Filter *.dart -Recurse -Exclude '.dart_tool', 'build' | ForEach-Object { $content = Get-Content $_.FullName -Raw; if ($content -match 'package:flutter_boilerplate/') { $content -replace 'package:flutter_boilerplate/', ('package:' + $newPkg + '/') | Set-Content $_.FullName -NoNewline; Write-Host ('  [Done] Updated package imports in ' + $_.FullName); } }; Replace-In-File 'flutter_boilerplate' $newPkg 'android/app/build.gradle'; Replace-In-File 'flutter_boilerplate' $newPkg 'android/app/src/main/AndroidManifest.xml'; Replace-In-File 'flutter_boilerplate' $newPkg 'ios/Runner.xcodeproj/project.pbxproj'; Replace-In-File 'flutter_boilerplate' $newPkg 'ios/Runner/Info.plist'; Write-Host ('Replacing app display name ''Flutter Boilerplate'' with ''' + $newName + '''...'); Replace-In-File 'Flutter Boilerplate' $newName 'android/app/src/main/AndroidManifest.xml'; Replace-In-File 'Flutter Boilerplate' $newName 'ios/Runner/Info.plist'; Replace-In-File 'Flutter Boilerplate' $newName 'pubspec.yaml'; Replace-In-File 'Flutter Boilerplate' $newName 'lib/core/constants/app_constants.dart'; }" "%NEW_PKG%" "%NEW_NAME%"

if %ERRORLEVEL% NEQ 0 (
    echo Error occurred during file renaming.
    exit /b %ERRORLEVEL%
)

echo ----------------------------------------
echo Running flutter pub get...
call flutter pub get

echo ----------------------------------------
echo Project rename complete!
exit /b 0

:usage
echo Usage: %~0 ^<package_name^> ^<app_display_name^>
echo   Arg 1: package name (snake_case) - e.g., my_new_app
echo   Arg 2: app display name (human readable) - e.g., "My New App"
exit /b 1
