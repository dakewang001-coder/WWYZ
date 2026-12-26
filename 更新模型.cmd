@echo off
setlocal
chcp 65001 >nul
pushd "%~dp0"
if "%~1"=="" goto usage
if /I not "%~x1"==".blend" goto usage
if not exist "%~f1" goto usage
if defined BLENDER_EXE if exist "%BLENDER_EXE%" goto export
set "BLENDER_EXE="
for /f "delims=" %%I in ('where.exe blender.exe 2^>nul') do if not defined BLENDER_EXE set "BLENDER_EXE=%%I"
if defined BLENDER_EXE goto export
for /d %%I in ("%ProgramFiles%\Blender Foundation\Blender *" "D:\apps\Blender *") do if exist "%%~fI\blender.exe" set "BLENDER_EXE=%%~fI\blender.exe"
if defined BLENDER_EXE goto export
echo 找不到 Blender，请将 blender.exe 所在目录加入 PATH，或设置 BLENDER_EXE。
goto fail
:export
echo Exporting "%~nx1" ...
"%BLENDER_EXE%" --background --disable-autoexec "%~f1" --python-exit-code 2 --python "%~dp0tools\export.py"
if errorlevel 1 goto fail
echo 更新完成。重新打开「武威一中·槐荫漫游.html」体验新版校园。
popd
if not defined WUWEI_BATCH pause
exit /b 0
:usage
echo 请把已保存的 .blend 文件拖到这个脚本上，即可更新游戏。
:fail
echo 更新未完成，请检查以上提示。
popd
if not defined WUWEI_BATCH pause
exit /b 1
