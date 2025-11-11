@echo off
echo 正在使用Tauri进行打包...

REM 检查是否已安装Tauri
where cargo >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ Rust/Cargo未安装，请先安装Rust
    echo 访问: https://rustup.rs/
    pause
    exit /b 1
)

REM 检查dist目录
if not exist "dist\index.html" (
    echo ❌ dist目录不存在，请先构建Web应用
    pause
    exit /b 1
)

REM 安装Tauri CLI
echo 安装Tauri CLI...
cargo install tauri-cli

REM 使用Tauri打包
echo 正在打包...
cd src-tauri
cargo tauri build

echo ✅ Tauri打包完成！
echo 📁 输出目录：src-tauri\target\release\bundle\
cd ..
pause