@echo off
echo 正在创建红丽写作静态文件分享包...
echo.

REM 创建分享包文件夹
mkdir "红丽写作-静态文件包"

REM 复制文件
echo 复制应用文件...
copy "dist\index.html" "红丽写作-静态文件包\" >nul
copy "dist\assets\*" "红丽写作-静态文件包\assets\" >nul

REM 复制使用说明
echo 复制使用说明...
copy "静态文件使用说明.md" "红丽写作-静态文件包\使用说明.txt" >nul

REM 创建压缩包
echo 创建压缩包...
powershell -command "Compress-Archive -Path '红丽写作-静态文件包' -DestinationPath '红丽写作-静态文件分享包.zip' -Force"

REM 清理临时文件夹
echo 清理临时文件...
rmdir /s /q "红丽写作-静态文件包"

echo.
echo ✅ 分享包创建完成！
echo 📁 文件名：红丽写作-静态文件分享包.zip
echo.
echo 📤 使用方法：
echo 1. 将zip文件发送给其他人
echo 2. 接收者解压后双击index.html即可使用
echo 3. 浏览器会提示安装PWA到桌面
echo.
pause