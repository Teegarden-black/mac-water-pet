@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

set "CSC=%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe"
set "FX=%WINDIR%\Microsoft.NET\Framework64\v4.0.30319"
if not exist "%CSC%" (
    set "CSC=%WINDIR%\Microsoft.NET\Framework\v4.0.30319\csc.exe"
    set "FX=%WINDIR%\Microsoft.NET\Framework\v4.0.30319"
)

if not exist "%CSC%" (
    echo [Error] .NET Framework 4.x compiler not found.
    pause
    exit /b 1
)

echo Building Windows Desktop Water Pet (WaterPet.exe)...
"%CSC%" /nologo /target:winexe /optimize+ /utf8output ^
  /win32icon:"%~dp0WaterPet.ico" ^
  /r:"%FX%\System.dll" ^
  /r:"%FX%\System.Core.dll" ^
  /r:"%FX%\System.Xaml.dll" ^
  /r:"%FX%\System.Drawing.dll" ^
  /r:"%FX%\System.Windows.Forms.dll" ^
  /r:"%FX%\System.Web.Extensions.dll" ^
  /r:"%FX%\WPF\WindowsBase.dll" ^
  /r:"%FX%\WPF\PresentationCore.dll" ^
  /r:"%FX%\WPF\PresentationFramework.dll" ^
  /out:"%~dp0WaterPet.exe" "%~dp0WaterPet.cs"

if errorlevel 1 (
    echo [Error] Build failed.
    pause
    exit /b 1
)

echo Successfully built "%~dp0WaterPet.exe"!
