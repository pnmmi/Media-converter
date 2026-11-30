@echo off
chcp 65001 >nul
title 媒体转换工具箱

:: Get the directory where this script lives
cd /d "%~dp0"

echo.
echo   ╔══════════════════════════════════════╗
echo   ║   🎬  媒体转换工具箱                ║
echo   ║  正在启动本地服务...               ║
echo   ╚══════════════════════════════════════╝
echo.

:: Try Python 3 first
python --version >nul 2>&1
if %errorlevel%==0 (
    echo 使用 Python 启动服务...
    start http://localhost:8080
    python -m http.server 8080 --bind 127.0.0.1
    goto :end
)

:: Try python3
python3 --version >nul 2>&1
if %errorlevel%==0 (
    echo 使用 Python3 启动服务...
    start http://localhost:8080
    python3 -m http.server 8080 --bind 127.0.0.1
    goto :end
)

:: Try Node.js
node --version >nul 2>&1
if %errorlevel%==0 (
    echo 使用 Node.js 启动服务...
    start http://localhost:8080
    node -e "const{createServer}=require('http'),{readFileSync,existsSync}=require('fs'),{extname,join}=require('path');const M={'.html':'text/html','.js':'text/javascript','.wasm':'application/wasm'};createServer((r,s)=>{const p=join(__dirname,r.url==='/'?'/index.html':r.url);if(existsSync(p)){s.writeHead(200,{'Content-Type':M[extname(p)]||'application/octet-stream'});s.end(readFileSync(p))}else{s.writeHead(404);s.end()}}).listen(8080,()=>console.log('http://localhost:8080'))"
    goto :end
)

echo ❌ 未找到 Python 或 Node.js
echo 请安装 Python (python.org) 或 Node.js (nodejs.org) 后重试
pause

:end
