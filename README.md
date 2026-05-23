<div align="center">

# 🦅 蓝鹰AI网关 | BlueEagle AI Gateway

**全球顶尖大模型统一API网关 — 一个入口，接入所有主流AI模型**

**One Gateway to Access All Leading AI Models**

[![Official Site](https://img.shields.io/badge/官网-Official_Site-blue)](https://ahg.codes)
[![0.09x Cost](https://img.shields.io/badge/消耗倍率-0.09x-green)](https://ahg.codes)
[![1:1 Recharge](https://img.shields.io/badge/充值比例-1:1-orange)](https://ahg.codes)
[![Official Pool](https://img.shields.io/badge/号池-100%25原生官方-blueviolet)](https://ahg.codes)
[![OpenAI Compatible](https://img.shields.io/badge/接口-OpenAI兼容-success)](https://ahg.codes)
[![Free Trial](https://img.shields.io/badge/测试-免费注册赠送-yellow)](https://ahg.codes)

> **9%的成本，100%的官方体验 — 充1元得1美元，用多少付多少，额度永不清零**

</div>

---

## 📖 项目简介 | About

**蓝鹰AI网关（BlueEagle AI Gateway）** 是一个高性能AI大模型API中转服务，致力于为开发者提供**最低成本、最高品质**的AI模型接入方案。

**BlueEagle AI Gateway** is a high-performance AI model API gateway, providing developers with the **lowest cost and highest quality** access to all leading AI models.

### 为什么选择蓝鹰？| Why BlueEagle?

| 特性 | 蓝鹰AI网关 | 其他中转站 |
|------|-----------|-----------|
| 💰 消耗倍率 | **0.09x（仅9%）** | 0.3x ~ 1.0x |
| 💳 充值比例 | **1:1（充1元=1美元）** | 1:5 ~ 1:10 |
| 🏢 号池来源 | **100%原生官方号池** | 共享/混合号池 |
| 🔒 数据安全 | 独立账号，数据隔离 | 多用户共享 |
| ⚡ 故障切换 | 毫秒级自动切换 | 手动/无切换 |
| 🔌 接口兼容 | 完全兼容OpenAI格式 | 部分兼容 |

---

## ✨ 核心优势 | Core Advantages

### 💰 极致性价比 — 0.09x 超低倍率
- 消耗仅为官方定价的 **9%**，节省超过90%的成本
- 按量计费，用多少付多少，**额度永久有效、永不清零**
- Only **9%** of official pricing. Pay as you go, credits never expire.

### 💳 1:1 充值比例
- **充1元人民币 = 1美元官方额度**，无汇率损耗
- 充值比例业界领先，真正实现"充多少用多少"
- **1 CNY = 1 USD** official credits. No exchange rate markup.

### 🏢 100% 原生官方号池
- 所有模型均来自**原生官方账号**，无掺假、无共享、无二次中转
- 响应速度与官方完全一致，质量零损耗
- All models served from **100% official accounts**. No mixing, no sharing, no relay.

### ⚡ 智能负载均衡 + 故障切换
- 多账号智能负载均衡，自动分配最优线路
- 毫秒级自动故障切换，服务可用性 > 99.9%
- Multi-account intelligent load balancing with millisecond-level failover.

### 🔌 零代码迁移
- 完全兼容 **OpenAI API 接口规范**
- 只需修改 `base_url` 和 `api_key`，即可无缝切换
- Fully compatible with **OpenAI API spec**. Switch with just 2 lines of code.

### 🎁 免费测试
- 注册即送测试额度，零成本体验所有模型
- Free trial credits upon registration. Try all models at zero cost.

---

## 📋 支持模型 | Supported Models

| 模型系列 | 支持模型 | 状态 |
|---------|---------|------|
| **OpenAI GPT** | GPT-4o, GPT-4o-mini, GPT-4-Turbo, GPT-4, GPT-3.5-Turbo, o1, o1-mini, o3-mini | ✅ 已支持 |
| **Anthropic Claude** | Claude 4 Sonnet, Claude 4 Opus, Claude 3.5 Sonnet, Claude 3.5 Haiku, Claude 3 Opus | ✅ 已支持 |
| **Google Gemini** | Gemini 2.5 Pro, Gemini 2.5 Flash, Gemini 2.0 Flash, Gemini 1.5 Pro | ✅ 已支持 |
| **Antigravity** | Antigravity 全系列 | ✅ 已支持 |
| **DeepSeek** | DeepSeek V3, DeepSeek R1 | 🔜 即将支持 |
| **通义千问** | Qwen-Max, Qwen-Plus | 🔜 即将支持 |
| **Meta Llama** | Llama 3, Llama 3.1 | 🔜 即将支持 |

> 📌 持续更新中，更多模型即将上线！访问 [https://ahg.codes](https://ahg.codes) 查看最新模型列表。

---

## 🚀 快速开始 | Quick Start

### 前置条件 | Prerequisites
1. 前往 [https://ahg.codes](https://ahg.codes) 注册账号
2. 获取你的 API Key（注册即送免费测试额度）

### 方式一：cURL

```bash
curl https://ahg.codes/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "user", "content": "Hello, BlueEagle!"}
    ],
    "temperature": 0.7
  }'
```

### 方式二：Python (OpenAI SDK)

```python
from openai import OpenAI

client = OpenAI(
    api_key="YOUR_API_KEY",
    base_url="https://ahg.codes/v1"
)

response = client.chat.completions.create(
    model="gpt-4o",
    messages=[
        {"role": "system", "content": "You are a helpful assistant."},
        {"role": "user", "content": "Hello, BlueEagle!"}
    ],
    temperature=0.7
)

print(response.choices[0].message.content)
```

### 方式三：Node.js

```javascript
import OpenAI from 'openai';

const client = new OpenAI({
  apiKey: 'YOUR_API_KEY',
  baseURL: 'https://ahg.codes/v1'
});

const response = await client.chat.completions.create({
  model: 'gpt-4o',
  messages: [
    { role: 'system', content: 'You are a helpful assistant.' },
    { role: 'user', content: 'Hello, BlueEagle!' }
  ],
  temperature: 0.7
});

console.log(response.choices[0].message.content);
```

### 流式输出示例 | Streaming Example

```python
from openai import OpenAI

client = OpenAI(
    api_key="YOUR_API_KEY",
    base_url="https://ahg.codes/v1"
)

stream = client.chat.completions.create(
    model="claude-4-sonnet",
    messages=[{"role": "user", "content": "写一首关于AI的诗"}],
    stream=True
)

for chunk in stream:
    if chunk.choices[0].delta.content:
        print(chunk.choices[0].delta.content, end="", flush=True)
```

> 💡 **提示**：所有已支持的模型均可通过上述方式调用，只需更改 `model` 参数即可。

---

## 💰 充值与计费 | Pricing & Billing

### 计费方式
- **按量计费**：根据实际Token消耗扣费，用多少付多少
- **额度永不过期**：充值的额度永久有效，不会清零
- **实时余额查询**：随时查看余额和消费明细

### 费用示例 | Cost Example

以 **GPT-4o** 为例（官方定价：$5/1M input tokens，$15/1M output tokens）：

| 使用量 | 官方费用 | 蓝鹰费用（0.09x） | 节省 |
|--------|---------|-------------------|------|
| 1M input tokens | $5.00 | **$0.45** | 91% |
| 1M output tokens | $15.00 | **$1.35** | 91% |
| 10M input + 5M output | $125.00 | **$11.25** | 91% |

> 🎯 **充100元人民币 = 100美元官方额度**，足够处理大量日常AI调用！

---

## ⚔️ 竞品对比 | Comparison

| 对比项 | 蓝鹰AI网关 | OpenAI官方 | 某知名中转站A | 某中转站B |
|--------|-----------|-----------|-------------|----------|
| GPT-4o 倍率 | **0.09x** | 1.0x | 0.5x | 0.3x |
| 充值比例 | **1:1** | 1:7.2 | 1:5 | 1:8 |
| 100元可用额度 | **~$100** | ~$13.9 | ~$20 | ~$12.5 |
| 号池质量 | **原生官方** | 官方 | 混合 | 共享 |
| 支持模型数 | **20+** | 10+ | 15+ | 10+ |
| 故障切换 | ✅ 毫秒级 | ❌ | ❌ | ❌ |
| 免费测试 | ✅ | ❌ | ❌ | ✅ |

---

## 📁 项目结构 | Project Structure

```
blue-eagle-ai-gateway/
├── README.md                    # 项目说明文档
├── README_EN.md                 # English README
├── LICENSE                      # MIT License
├── examples/
│   ├── python_example.py        # Python 调用示例
│   ├── node_example.js          # Node.js 调用示例
│   └── curl_example.sh          # cURL 调用示例
└── .gitignore
```

---

## 📞 联系与支持 | Contact & Support

- 🌐 **官方网站**：[https://ahg.codes](https://ahg.codes)
- 📧 **邮箱**：通过官网联系
- 💬 **在线客服**：官网在线客服支持

---

## ⚠️ 免责声明 | Disclaimer

本项目仅供学习交流使用。使用者应当遵守所在地区的法律法规，不得将本服务用于任何违法违规用途。本服务不对因使用不当造成的任何损失承担责任。

This project is for educational and communication purposes only. Users must comply with local laws and regulations. The service is not responsible for any losses caused by improper use.

---

<div align="center">

**⭐ 如果这个项目对你有帮助，请给一个 Star！⭐**

**If you find this project helpful, please give it a Star! ⭐**

Made with ❤️ by [BlueEagle AI Gateway](https://ahg.codes)

</div>
