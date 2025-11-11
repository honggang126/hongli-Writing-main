#!/bin/bash

echo "正在构建红丽写作桌面应用..."

echo "步骤1: 安装Electron依赖..."
npm install electron electron-builder --save-dev

echo "步骤2: 构建Web应用..."
npm run build

echo "步骤3: 打包桌面应用..."
npm run dist

echo "构建完成！安装包位于 release 文件夹中"