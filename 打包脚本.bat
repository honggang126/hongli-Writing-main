@echo off
echo 正在安装Electron...
call npm install electron electron-builder --save-dev

echo 正在打包桌面应用...
call npx electron-builder --config package-electron-simple.json

echo 打包完成！
echo 安装程序位置: release\红丽写作 Setup 1.0.0.exe
pause