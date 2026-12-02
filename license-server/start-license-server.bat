@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

echo ========================================================
echo   GearBox Pro V6.0 授权签发管理服务器 - 一键启动
echo ========================================================
echo.

where node >nul 2>nul
if errorlevel 1 (
  echo [错误] 未检测到 Node.js，请先安装 Node.js 18 或更高版本。
  pause
  exit /b 1
)

if not exist "%~dp0keys\private.pem" (
  echo [提示] 未检测到私钥文件 keys\private.pem，请先运行：node keygen.js
  pause
  exit /b 1
)

set "LICENSE_SERVER_HOST=127.0.0.1"
set "LICENSE_SERVER_PORT=8090"

set /p "LICENSE_ADMIN_TOKEN=请输入管理员口令（至少 12 位）: "
if "%LICENSE_ADMIN_TOKEN%"=="" (
  echo [错误] 管理员口令不能为空！
  pause
  exit /b 1
)

echo.
echo 正在启动授权签发服务器 (http://%LICENSE_SERVER_HOST%:%LICENSE_SERVER_PORT%)...
echo 2 秒后将自动打开授权管理网页，关闭本窗口即可停止服务。
echo.

start "" cmd /c "timeout /t 2 /nobreak >nul && start http://%LICENSE_SERVER_HOST%:%LICENSE_SERVER_PORT%/"
node "%~dp0server.js"
pause
