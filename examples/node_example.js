/**
 * BlueEagle AI Gateway - Node.js 调用示例
 * 蓝鹰AI网关 Node.js 示例代码
 *
 * 支持模型：GPT-4o, Claude 4 Sonnet, Gemini 2.5 Pro 等
 * 安装依赖：npm install openai
 */

import OpenAI from 'openai';

// ============ 配置 ============
const API_KEY = 'YOUR_API_KEY';  // 替换为你的蓝鹰API Key，在 https://ahg.codes 获取
const BASE_URL = 'https://ahg.codes/v1';
// ==============================

const client = new OpenAI({
  apiKey: API_KEY,
  baseURL: BASE_URL,
});

// 基础对话示例
async function basicChat() {
  const response = await client.chat.completions.create({
    model: 'gpt-4o',  // 可替换为: claude-4-sonnet, gemini-2.5-pro 等
    messages: [
      { role: 'system', content: '你是一个有帮助的AI助手。' },
      { role: 'user', content: '你好，请介绍一下蓝鹰AI网关的核心优势。' },
    ],
    temperature: 0.7,
    max_tokens: 1024,
  });

  console.log('回复内容：');
  console.log(response.choices[0].message.content);
  console.log(`\n消耗 Tokens: ${response.usage.total_tokens}`);
}

// 流式输出示例
async function streamingChat() {
  console.log('流式回复：');
  const stream = await client.chat.completions.create({
    model: 'claude-4-sonnet',
    messages: [
      { role: 'user', content: '写一首关于人工智能的短诗' },
    ],
    stream: true,
  });

  for await (const chunk of stream) {
    const content = chunk.choices[0]?.delta?.content;
    if (content) {
      process.stdout.write(content);
    }
  }
  console.log();
}

// 多轮对话示例
async function multiTurnChat() {
  const messages = [
    { role: 'system', content: '你是一个专业的编程助手。' },
    { role: 'user', content: '什么是API网关？' },
  ];

  // 第一轮
  let response = await client.chat.completions.create({
    model: 'gpt-4o-mini',
    messages,
    temperature: 0.7,
  });
  const assistantReply = response.choices[0].message.content;
  console.log(`助手：${assistantReply}\n`);

  // 第二轮（带上下文）
  messages.push({ role: 'assistant', content: assistantReply });
  messages.push({ role: 'user', content: '能给我一个JavaScript调用示例吗？' });

  response = await client.chat.completions.create({
    model: 'gpt-4o-mini',
    messages,
    temperature: 0.7,
  });
  console.log(`助手：${response.choices[0].message.content}`);
}

// 查看可用模型列表
async function listModels() {
  const models = await client.models.list();
  console.log('可用模型列表：');
  for (const model of models.data) {
    console.log(`  - ${model.id}`);
  }
}

// ============ 运行 ============
console.log('='.repeat(50));
console.log('🦅 蓝鹰AI网关 Node.js 示例');
console.log('='.repeat(50));

basicChat().catch(console.error);

// 取消注释以运行其他示例
// streamingChat().catch(console.error);
// multiTurnChat().catch(console.error);
// listModels().catch(console.error);
