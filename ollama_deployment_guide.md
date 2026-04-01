# Ollama 本地AI模型部署与使用指南

## 一、Ollama 简介
Ollama是一个轻量级、开源的本地AI模型部署工具，允许您在自己的计算机上运行大型语言模型（LLM），无需联网或依赖第三方API服务。

## 二、系统要求
- **操作系统**：Windows 10/11、macOS 11+、Linux（支持主流发行版）
- **内存**：至少8GB RAM（推荐16GB+）
- **存储**：至少10GB可用空间（llama3模型约4GB）
- **处理器**：支持AVX2指令集的现代CPU（推荐使用有CUDA支持的NVIDIA GPU加速）

## 三、Ollama 安装步骤

### 1. Windows系统安装

#### 方法一：官方安装包（推荐）
1. 访问Ollama官方网站：[https://ollama.com/download](https://ollama.com/download)
2. 点击"Download for Windows"按钮下载安装包
3. 双击下载的安装包（.exe文件），按照安装向导完成安装
4. 安装完成后，Ollama服务将自动启动

#### 方法二：使用WSL（适用于Windows 10/11专业版）
1. 启用WSL功能并安装Ubuntu
2. 在WSL终端中运行：`curl https://ollama.ai/install.sh | sh`

### 2. macOS系统安装
1. 访问Ollama官方网站：[https://ollama.com/download](https://ollama.com/download)
2. 点击"Download for macOS"按钮下载安装包
3. 打开下载的.dmg文件，将Ollama拖到Applications文件夹
4. 从Launchpad或Applications文件夹启动Ollama

### 3. Linux系统安装
在终端中运行以下命令：
```bash
curl https://ollama.ai/install.sh | sh
```

## 四、下载AI模型

### 1. 基本命令
Ollama安装完成后，打开命令行工具（Windows使用CMD或PowerShell，macOS/Linux使用Terminal），运行以下命令下载模型：

```bash
# 下载Llama 3模型（推荐）
ollama pull llama3

# 下载其他模型示例
ollama pull llama2       # Llama 2模型
ollama pull mistral     # Mistral模型
ollama pull gemma       # Google Gemma模型
```

### 2. 查看已下载模型
```bash
ollama list
```

## 五、启动和管理Ollama服务

### 1. 服务状态检查
- **Windows**：Ollama安装后会自动启动，可在任务管理器中查看"ollama.exe"进程
- **macOS**：可在菜单栏中查看Ollama图标
- **Linux**：使用以下命令检查服务状态：
  ```bash
  systemctl status ollama
  ```

### 2. 手动启动服务
```bash
# Linux系统
systemctl start ollama

# Windows系统（如果服务未自动启动）
net start ollama
```

### 3. 测试Ollama API
在浏览器或命令行中测试Ollama API是否正常工作：

```bash
curl http://localhost:11434/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{"model": "llama3", "messages": [{"role": "user", "content": "你好，Ollama！"}], "temperature": 0.7}'
```

如果返回JSON格式的响应，说明Ollama服务已正常运行。

## 六、与系统集成使用

### 1. 系统配置说明
- **配置文件**：`application.yml`已配置为使用Ollama API
- **API地址**：`http://localhost:11434/v1/chat/completions`
- **使用模型**：`llama3`

### 2. 使用步骤
1. **启动Ollama服务**（如果尚未运行）
2. **启动Spring Boot应用**
3. **访问系统**：打开浏览器访问您的应用
4. **使用智能分析功能**：
   - 进入营销建议管理模块
   - 选择商品名称/编号
   - 点击"提交"按钮
   - 系统将自动调用本地Ollama API进行分析
   - 查看自动生成的"建议类型"和"建议理由"

## 七、常见问题与解决方案

### 1. 服务无法启动
- **问题**：Ollama服务无法启动或连接
- **解决方案**：
  - 检查系统是否满足最低要求
  - 确保已正确安装Ollama
  - 检查端口11434是否被占用
  - 查看日志文件：
    - Windows：`C:\Users\{用户名}\.ollama\logs\ollama.log`
    - macOS/Linux：`~/.ollama/logs/ollama.log`

### 2. 模型下载缓慢
- **问题**：模型下载速度慢或失败
- **解决方案**：
  - 检查网络连接
  - 尝试在不同时间段下载
  - 考虑使用网络加速工具

### 3. API调用失败
- **问题**：系统调用Ollama API失败
- **解决方案**：
  - 检查Ollama服务是否正在运行
  - 验证API地址是否正确：`http://localhost:11434/v1/chat/completions`
  - 检查模型名称是否正确（`llama3`）
  - 查看系统日志获取详细错误信息

### 4. 生成内容质量问题
- **问题**：AI生成的建议质量不高
- **解决方案**：
  - 尝试使用更大的模型（如`llama3:70b`）
  - 调整系统提示词（在`DeepSeekServiceImpl.java`中修改）
  - 增加`max_tokens`参数值以获取更详细的响应

## 八、高级配置

### 1. 配置GPU加速
如果您有NVIDIA GPU，可以配置Ollama使用GPU加速：

```bash
# 设置CUDA可见设备
set OLLAMA_CUDA_VISIBLE_DEVICES=0  # Windows
export OLLAMA_CUDA_VISIBLE_DEVICES=0  # macOS/Linux

# 重启Ollama服务
```

### 2. 自定义模型参数
在系统中使用Ollama API时，可以调整以下参数：
- `temperature`：控制生成内容的随机性（0.0-1.0，值越大越随机）
- `max_tokens`：控制生成内容的最大长度
- `top_p`：控制核采样概率（0.0-1.0）

这些参数可以在`DeepSeekServiceImpl.java`的`getAISuggestion`方法中修改。

## 九、总结

通过Ollama本地部署，您可以：
- **完全控制**：AI模型运行在您自己的计算机上
- **无需联网**：不依赖外部API服务
- **免费使用**：无需支付API费用
- **隐私安全**：数据不会发送到外部服务器

如果您在使用过程中遇到任何问题，请参考本指南的"常见问题与解决方案"部分，或访问[Ollama官方文档](https://github.com/ollama/ollama/blob/main/docs/README.md)获取更多帮助。