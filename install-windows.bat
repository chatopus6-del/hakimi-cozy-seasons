@echo off
setlocal
chcp 65001 >nul
set "SRC=%~dp0"
if "%SRC:~-1%"=="\" set "SRC=%SRC:~0,-1%"
set "DST=%USERPROFILE%\.gemini\config\plugins\hakimi-cozy-seasons"
if "%DST:~-1%"=="\" set "DST=%DST:~0,-1%"

if /I "%SRC%"=="%DST%" (
  echo [提示] 当前已在目标插件目录中，无需重复安装。
  echo 目录：%DST%
  if not defined HAKIMI_NO_PAUSE pause
  exit /b 0
)

if not exist "%SRC%\plugin.json" goto :missing_src
if not exist "%SRC%\themes" goto :missing_src
if not exist "%SRC%\assets" goto :missing_src

echo 正在安装「哈基米 · 温馨物语 (Hakimi Cozy Seasons)」动态壁纸主题插件...
if not exist "%DST%" mkdir "%DST%"
if errorlevel 1 goto :copy_fail
if exist "%DST%\themes" rmdir /s /q "%DST%\themes"
if exist "%DST%\assets" rmdir /s /q "%DST%\assets"

xcopy "%SRC%\plugin.json" "%DST%\" /Y /R /Q >nul
if errorlevel 1 goto :copy_fail
xcopy "%SRC%\themes" "%DST%\themes\" /E /I /Y /R /Q >nul
if errorlevel 1 goto :copy_fail
xcopy "%SRC%\assets" "%DST%\assets\" /E /I /Y /R /Q >nul
if errorlevel 1 goto :copy_fail
if exist "%SRC%\README.md" xcopy "%SRC%\README.md" "%DST%\" /Y /R /Q >nul
if exist "%SRC%\LICENSE" xcopy "%SRC%\LICENSE" "%DST%\" /Y /R /Q >nul

echo.
echo 安装完成！插件已保存到：
echo   %DST%
echo.
echo 请打开 Antigravity -^> Plugins -^> 哈基米 · 温馨物语 -^> Themes 查看全部 3 套动态主题并点击 Apply。
echo （首次安装如未立即显示，重启一次 Antigravity 即可）
if not defined HAKIMI_NO_PAUSE pause
exit /b 0

:missing_src
echo [错误] 未找到完整的插件文件（plugin.json / themes / assets）。
echo 如果你是从 ZIP 压缩包里直接双击运行的，请先完整解压文件夹后再运行本脚本！
if not defined HAKIMI_NO_PAUSE pause
exit /b 1

:copy_fail
echo [错误] 复制文件失败，请检查目录权限或关闭占用文件后重试。
if not defined HAKIMI_NO_PAUSE pause
exit /b 1
