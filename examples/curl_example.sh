#!/bin/bash
# ============================================
# BlueEagle AI Gateway - cURL 调用示例
# 蓝鹰AI网关 cURL 示例代码
# ============================================

# ============ 配置 ============
API_KEY="YOUR_API_KEY"  # 替换为你的蓝鹰API Key，在 https://ahg.codes 获取
BASE_URL="https://ahg.codes/v1"
# ==============================

echo "🦅 蓝鹰AI网关 cURL 示例"
echo "=========================================="
echo ""

# ------------------------------------------
# 1. 基础对话 - GPT-4o
# ------------------------------------------
echo ">>> 1. 基础对话 (GPT-4o)"
echo "------------------------------------------"
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "system", "content": "You are a helpful assistant."},
      {"role": "user", "content": "Hello, BlueEagle!"}
    ],
    "temperature": 0.7,
    "max_tokens": 256
  }' | python3 -m json.tool 2>/dev/null || echo "(请安装 jq 或 python3 以格式化输出)"

echo ""
echo ""

# ------------------------------------------
# 2. Claude 4 Sonnet 对话
# ------------------------------------------
echo ">>> 2. Claude 4 Sonnet 对话"
echo "------------------------------------------"
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "claude-4-sonnet",
    "messages": [
      {"role": "user", "content": "用一句话介绍蓝鹰AI网关"}
    ],
    "temperature": 0.7,
    "max_tokens": 256
  }' | python3 -m json.tool 2>/dev/null || echo "(请安装 jq 或 python3 以格式化输出)"

echo ""
echo ""

# ------------------------------------------
# 3. Gemini 2.5 Pro 对话
# ------------------------------------------
echo ">>> 3. Gemini 2.5 Pro 对话"
echo "------------------------------------------"
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gemini-2.5-pro",
    "messages": [
      {"role": "user", "content": "What is an AI API Gateway?"}
    ],
    "temperature": 0.7,
    "max_tokens": 256
  }' | python3 -m json.tool 2>/dev/null || echo "(请安装 jq 或 python3 以格式化输出)"

echo ""
echo ""

# ------------------------------------------
# 4. 流式输出示例
# ------------------------------------------
echo ">>> 4. 流式输出 (GPT-4o-mini, Stream)"
echo "------------------------------------------"
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gpt-4o-mini",
    "messages": [
      {"role": "user", "content": "用10个字以内介绍自己"}
    ],
    "stream": true
  }'

echo ""
echo ""

# ------------------------------------------
# 5. 查看可用模型列表
# ------------------------------------------
echo ">>> 5. 查看可用模型列表"
echo "------------------------------------------"
curl -s "${BASE_URL}/models" \
  -H "Authorization: Bearer ${API_KEY}" | python3 -m json.tool 2>/dev/null || echo "(请安装 jq 或 python3 以格式化输出)"

echo ""
echo "=========================================="
echo "✅ 示例执行完毕"
echo "🌐 官网: https://ahg.codes"
