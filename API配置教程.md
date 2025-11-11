# 🔑 API配置教程

## 📺 视频教程
- **API配置教程**: https://www.bilibili.com/video/BV1keKgzaER2
- **本地部署教程**: https://www.bilibili.com/video/BV1AYKgzAEne

## 🎯 支持的AI服务商

红丽写作支持所有兼容OpenAI API格式的大模型服务：

| 服务商 | 推荐模型 | 特点 | 官方网址 |
|--------|----------|------|----------|
| **OpenAI** | GPT-4o, GPT-4-turbo | 通用性强，创作质量高 | https://platform.openai.com |
| **Anthropic** | Claude-3.5-Sonnet, Claude-4 | 长文本处理，逻辑性强 | https://console.anthropic.com |
| **Google** | Gemini-2.0-pro, Gemini-2.5-pro | 多模态支持，响应快 | https://makersuite.google.com |
| **DeepSeek** | DeepSeek-V3, DeepSeek-R1 | 中文优化，性价比高 | https://platform.deepseek.com |
| **通义千问** | Qwen-Max, Qwen-Plus | 阿里系，中文理解好 | https://dashscope.aliyun.com |
| **文心一言** | ERNIE-4.0, ERNIE-3.5 | 百度系，中文创作 | https://console.bce.baidu.com |
| **智谱AI** | GLM-4, GLM-3-Turbo | 清华系，中文优化 | https://open.bigmodel.cn |

## 🔧 配置步骤

### 第一步：获取API密钥

#### 1. OpenAI 配置
```bash
# 获取API Key
1. 访问 https://platform.openai.com/api-keys
2. 点击 "Create new secret key"
3. 保存生成的API Key

# 配置参数
API Key: sk-your-api-key-here
Base URL: https://api.openai.com/v1
Model: gpt-4o 或 gpt-3.5-turbo
```

#### 2. Claude 配置
```bash
# 获取API Key
1. 访问 https://console.anthropic.com/
2. 进入 API Keys 页面
3. 创建新的 API Key

# 配置参数
API Key: sk-ant-your-api-key-here
Base URL: https://api.anthropic.com/v1
Model: claude-3-5-sonnet-20241022
```

#### 3. Gemini 配置
```bash
# 获取API Key
1. 访问 https://makersuite.google.com/app/apikey
2. 点击 "Create API Key"
3. 选择项目或创建新项目

# 配置参数
API Key: AIzaYourApiKeyHere
Base URL: https://generativelanguage.googleapis.com/v1beta
Model: gemini-2.0-pro-exp
```

#### 4. DeepSeek 配置
```bash
# 获取API Key
1. 访问 https://platform.deepseek.com/api_keys
2. 注册/登录账号
3. 创建新的 API Key

# 配置参数
API Key: sk-your-deepseek-key-here
Base URL: https://api.deepseek.com/v1
Model: deepseek-chat
```

### 第二步：在应用中配置

1. **打开应用**: 启动红丽写作
2. **进入配置页面**: 点击右上角「⚙️ 设置」→「API配置」
3. **添加配置**: 点击「添加API配置」
4. **填写信息**:
   - 配置名称（自定义，如：我的GPT-4）
   - API密钥
   - 自定义Base URL（如果需要）
   - 选择模型
   - 设置最大Token数（默认4000）

### 第三步：测试配置

1. **保存配置**: 点击「保存」按钮
2. **测试连接**: 点击「测试连接」按钮
3. **验证成功**: 看到"连接成功"提示
4. **设为默认**: 可设为默认使用的API配置

## 💡 推荐配置方案

### 🔰 新手推荐（免费/低成本）
```
服务商：DeepSeek
模型：deepseek-chat
优点：中文优化好，价格便宜，有免费额度
成本：约￥0.01/千字
```

### 📖 创作专用（高质量）
```
服务商：Claude
模型：claude-3-5-sonnet-20241022
优点：长文本处理强，逻辑性好，创作质量高
成本：约￥0.06/千字
```

### ⚡ 速度优先（快速响应）
```
服务商：Gemini
模型：gemini-2.0-pro-exp
优点：响应速度快，支持多模态
成本：目前免费
```

### 🎯 平衡选择（综合性能）
```
服务商：OpenAI
模型：gpt-4o
优点：通用性强，综合能力均衡
成本：约￥0.03/千字
```

## ⚠️ 注意事项

### 🔒 安全提醒
- **不要分享API密钥**：API密钥相当于密码，泄露可能导致费用损失
- **设置使用限额**：在服务商控制台设置月度使用上限
- **定期轮换密钥**：建议定期更换API密钥
- **使用环境变量**：生产环境建议使用环境变量存储密钥

### 💰 费用控制
- **监控使用量**：定期检查API使用统计
- **设置预算警报**：在服务商控制台设置费用警报
- **选择合适的模型**：根据需求选择性价比高的模型
- **控制Token数量**：合理设置最大Token参数

### 🛠️ 常见问题

#### Q1: 连接失败怎么办？
```
1. 检查API密钥是否正确
2. 确认账户是否有余额/额度
3. 检查网络连接
4. 验证Base URL是否正确
5. 查看服务商状态页面
```

#### Q2: 响应速度慢？
```
1. 选择距离近的服务器
2. 使用较小的模型
3. 减少Token数量
4. 检查本地网络状况
```

#### Q3: 内容质量不佳？
```
1. 尝试更换模型
2. 调整提示词
3. 增加上下文信息
4. 使用更高级的模型
```

## 📚 相关资源

- **GitHub项目**: https://github.com/ponysb/91Writing
- **在线演示**: https://xiezuo.91hub.vip
- **官方文档**: 查看项目README.md
- **技术支持**: 通过GitHub Issues反馈问题

## 🎬 视频教程补充

基于哔哩哔哩视频教程 BV1hgCFBZE34 的内容补充：

### 视频要点：
1. **项目介绍**: 91写作是开源的AI小说创作工具
2. **纯前端设计**: 所有数据本地存储，保护隐私
3. **API配置**: 用户需自行配置AI服务API
4. **多模型支持**: 支持GPT、Claude、Gemini等主流AI模型

### 本地部署步骤：
```bash
# 1. 克隆项目
git clone https://github.com/ponysb/91Writing.git

# 2. 安装依赖
npm install

# 3. 启动开发服务器
npm run dev

# 4. 配置API
访问 http://localhost:5173 进行API配置
```

---

💡 **提示**: 配置完成后，就可以开始您的AI辅助创作之旅了！