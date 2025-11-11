@echo off
echo 正在使用NW.js进行打包...

REM 检查是否已安装NW.js
where nw >nul 2>nul
if %errorlevel% neq 0 (
    echo NW.js未安装，正在安装...
    call npm install -g nw
    if %errorlevel% neq 0 (
        echo ❌ NW.js安装失败
        pause
        exit /b 1
    )
)

REM 检查dist目录
if not exist "dist\index.html" (
    echo ❌ dist目录不存在，请先构建Web应用
    pause
    exit /b 1
)

REM 复制package.json到dist目录
copy nwjs-package.json dist\package.json >nul

REM 使用NW.js打包
echo 正在打包...
cd dist
nwbuild -p win64 -v 0.82.0 -o ../release/nwjs .

echo ✅ NW.js打包完成！
echo 📁 输出目录：release\nwjs\
cd ..
pause