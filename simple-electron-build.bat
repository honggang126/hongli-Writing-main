@echo off
echo 正在构建红丽写作桌面应用...

echo 步骤1: 安装Electron...
cd /d "%~dp0"
if not exist "electron-package" mkdir electron-package
cd electron-package

echo 步骤2: 创建Electron包...
echo { > package.json
echo   "name": "novel-writing-electron", >> package.json
echo   "version": "1.0.0", >> package.json
echo   "description": "红丽写作 - 桌面版", >> package.json
echo   "main": "main.js", >> package.json
echo   "scripts": { >> package.json
echo     "start": "electron main.js", >> package.json
echo     "build": "electron-builder" >> package.json
echo   }, >> package.json
echo   "build": { >> package.json
echo     "appId": "com.novel.writing.app", >> package.json
echo     "productName": "红丽写作", >> package.json
echo     "directories": { >> package.json
echo       "output": "../release" >> package.json
echo     }, >> package.json
echo     "files": [ >> package.json
echo       "../dist/**/*", >> package.json
echo       "main.js" >> package.json
echo     ], >> package.json
echo     "win": { >> package.json
echo       "target": "nsis" >> package.json
echo     } >> package.json
echo   }, >> package.json
echo   "devDependencies": { >> package.json
echo     "electron": "^27.0.0", >> package.json
echo     "electron-builder": "^24.6.4" >> package.json
echo   } >> package.json
echo } >> package.json

echo 步骤3: 创建主进程文件...
echo const { app, BrowserWindow } = require('electron'); >> main.js
echo const path = require('path'); >> main.js
echo  >> main.js
echo function createWindow() { >> main.js
echo   const mainWindow = new BrowserWindow({ >> main.js
echo     width: 1200, >> main.js
echo     height: 800, >> main.js
echo     webPreferences: { >> main.js
echo       nodeIntegration: true, >> main.js
echo       contextIsolation: false >> main.js
echo     } >> main.js
echo   }); >> main.js
echo  >> main.js
echo   mainWindow.loadFile(path.join(__dirname, '../dist/index.html')); >> main.js
echo   mainWindow.setMenuBarVisibility(false); >> main.js
echo } >> main.js
echo  >> main.js
echo app.whenReady().then(createWindow); >> main.js
echo  >> main.js
echo app.on('window-all-closed', function () { >> main.js
echo   if (process.platform !== 'darwin') app.quit(); >> main.js
echo }); >> main.js

echo 步骤4: 安装依赖...
call npm install

echo 步骤5: 打包应用...
call npm run build

echo 构建完成！
echo 安装包位于 release 文件夹中
echo 按任意键退出...
pause