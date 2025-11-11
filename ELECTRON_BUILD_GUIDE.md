# 红丽写作 - 桌面软件打包指南

## 🎯 快速开始

项目已经配置好Electron支持，可以通过以下方式打包成桌面软件：

## 📦 打包方式

### 方式1：自动打包（推荐）
双击运行 `simple-electron-build.bat` 即可自动完成所有打包步骤。

### 方式2：手动打包
```bash
# 1. 确保Web应用已构建
npm run build

# 2. 进入Electron打包目录
cd electron-package

# 3. 安装依赖
npm install

# 4. 打包应用
npm run build
```

## 🚀 启动方式

### 开发模式
```bash
# 启动Web开发服务器
npm run dev
```
访问 http://localhost:7520/

### 桌面软件模式
打包完成后，安装包会生成在 `release` 文件夹中：

- Windows: `红丽写作 Setup 1.0.0.exe`
- Mac: `红丽写作-1.0.0.dmg`
- Linux: `红丽写作-1.0.0.AppImage`

## 📁 文件结构

```
91Writing-main/
├── dist/                    # Web构建文件
├── electron-package/        # Electron打包目录
├── release/                 # 最终安装包
├── electron-main.js         # Electron主进程（备用）
├── package.json            # 主项目配置
├── package-electron.json   # Electron配置（备用）
├── simple-electron-build.bat # 自动打包脚本
└── ELECTRON_BUILD_GUIDE.md # 本指南
```

## ⚙️ 技术栈

- **前端**: Vue 3 + Element Plus + Vite
- **桌面**: Electron
- **构建**: electron-builder

## 🔧 自定义配置

### 修改窗口大小
编辑 `electron-package/main.js`：
```javascript
const mainWindow = new BrowserWindow({
  width: 1200,    // 修改宽度
  height: 800,    // 修改高度
})
```

### 修改应用名称
编辑 `electron-package/package.json`：
```json
{
  "build": {
    "productName": "您的应用名称"
  }
}
```

## 📱 系统要求

- Windows 7+ / macOS 10.11+ / Linux
- 内存: 2GB+
- 存储: 200MB+

## 🎉 特性

- ✅ 完整的写作功能
- ✅ 本地数据存储
- ✅ 离线使用
- ✅ 自动更新支持
- ✅ 原生桌面体验

## 🔍 故障排除

### 打包失败
1. 确保已安装Node.js 16+
2. 清理npm缓存: `npm cache clean --force`
3. 删除node_modules重新安装

### 应用无法启动
1. 检查dist文件夹是否存在
2. 确认index.html在dist目录中
3. 查看控制台错误信息

## 📞 支持

如有问题，请通过以下方式联系：
- QQ群: 1035396790、1012170169
- 邮箱: 1090879115@qq.com