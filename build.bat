@echo off
rem Builds build\version.dll with Visual Studio or its Build Tools.
setlocal
cd /d "%~dp0"

set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
for /f "usebackq delims=" %%i in (`"%VSWHERE%" -latest -products * -find MSBuild\**\Bin\MSBuild.exe`) do set "MSBUILD=%%i"
if not defined MSBUILD goto nobuildtools

"%MSBUILD%" version-proxy.vcxproj /p:Configuration=Release /p:Platform=Win32 "/p:OutDir=%~dp0build\\" /v:minimal
if errorlevel 1 goto failed

echo.
echo Done. version.dll is in the build folder.
pause
exit /b 0

:nobuildtools
echo Visual Studio Build Tools were not found.
pause
exit /b 1

:failed
echo.
echo The build failed, see the messages above.
pause
exit /b 1
