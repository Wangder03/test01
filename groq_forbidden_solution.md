# Groq API 403 Forbidden 错误解决方案

## 错误原因分析
403 Forbidden错误通常表示服务器已识别您的身份，但您没有权限访问请求的资源。针对Groq API，可能的原因包括：

### 1. 网络访问限制
- Groq可能在某些地区无法直接访问
- 需要使用代理或VPN服务

### 2. API密钥问题
- API密钥无效或已过期
- 密钥格式不正确
- 密钥权限不足

### 3. 请求配置错误
- 使用了HTTP而不是HTTPS
- 请求头配置不正确
- API端点URL错误

## 解决方案

### 1. 网络访问解决方案
如果是访问Groq官网时遇到此问题：
- 尝试使用VPN服务连接到其他地区网络
- 考虑使用Cloudflare等代理服务
- 检查本地网络是否有防火墙或安全软件限制

### 2. API密钥验证
- 确认API密钥是否正确复制（无多余空格）
- 登录Groq控制台检查密钥状态：https://console.groq.com/
- 如果密钥无效，重新生成新的API密钥
- 确保密钥具有必要的权限（默认生成的密钥通常具有所有权限）

### 3. 请求配置检查
在系统中使用Groq API时，确保：
- API URL使用HTTPS协议：`https://api.groq.com/openai/v1/chat/completions`
- 认证头格式正确：`Authorization: Bearer ${apiKey}`
- 请求参数符合Groq API要求

## 系统配置检查步骤

### 1. 验证配置文件
检查`application.yml`中的Groq配置：
```yaml
groq:
  api:
    key: your-actual-groq-api-key  # 确保密钥正确
    url: https://api.groq.com/openai/v1/chat/completions  # 使用HTTPS
    model: llama3-70b-8192
    enabled: true
```

### 2. 验证服务实现
检查`DeepSeekServiceImpl.java`中的请求头配置：
```java
// 确保请求头包含正确的Authorization
connection.setRequestProperty("Authorization", "Bearer " + apiKey);
```

## 替代方案
如果上述方法都无法解决问题，可以考虑：

### 1. 切换回本地Ollama
Ollama无需网络连接，不会受访问限制影响：
- 在`application.yml`中启用Ollama配置
- 禁用Groq配置
- 确保本地Ollama服务正在运行

### 2. 尝试其他免费AI API
- OpenAI API（有免费额度）
- Anthropic API（Claude，有免费额度）
- 百度文心一言API
- 阿里通义千问API

## 联系支持
如果问题仍然存在，可以：
- 访问Groq官方支持页面：https://console.groq.com/support
- 提交工单详细描述您的问题
- 提供错误截图和请求详情

## 测试命令
使用curl测试API连接（替换为您的密钥）：
```bash
curl -v https://api.groq.com/openai/v1/chat/completions \
  -H "Authorization: Bearer your-actual-groq-api-key" \
  -H "Content-Type: application/json" \
  -d '{"model": "llama3-70b-8192", "messages": [{"role": "user", "content": "你好"}], "temperature": 0.7}'
```

查看详细的请求和响应信息，有助于定位问题。