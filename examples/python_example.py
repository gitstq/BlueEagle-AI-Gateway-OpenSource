"""
BlueEagle AI Gateway - Python 调用示例
蓝鹰AI网关 Python 示例代码

支持模型：GPT-4o, Claude 4 Sonnet, Gemini 2.5 Pro 等
安装依赖：pip install openai
"""

from openai import OpenAI

# ============ 配置 ============
API_KEY = "YOUR_API_KEY"  # 替换为你的蓝鹰API Key，在 https://ahg.codes 获取
BASE_URL = "https://ahg.codes/v1"
# ==============================


def basic_chat():
    """基础对话示例"""
    client = OpenAI(api_key=API_KEY, base_url=BASE_URL)

    response = client.chat.completions.create(
        model="gpt-4o",  # 可替换为: claude-4-sonnet, gemini-2.5-pro 等
        messages=[
            {"role": "system", "content": "你是一个有帮助的AI助手。"},
            {"role": "user", "content": "你好，请介绍一下蓝鹰AI网关的核心优势。"}
        ],
        temperature=0.7,
        max_tokens=1024
    )

    print("回复内容：")
    print(response.choices[0].message.content)
    print(f"\n消耗 Tokens: {response.usage.total_tokens}")


def streaming_chat():
    """流式输出示例"""
    client = OpenAI(api_key=API_KEY, base_url=BASE_URL)

    print("流式回复：")
    stream = client.chat.completions.create(
        model="claude-4-sonnet",
        messages=[
            {"role": "user", "content": "写一首关于人工智能的短诗"}
        ],
        stream=True
    )

    for chunk in stream:
        if chunk.choices[0].delta.content:
            print(chunk.choices[0].delta.content, end="", flush=True)
    print()


def multi_turn_chat():
    """多轮对话示例"""
    client = OpenAI(api_key=API_KEY, base_url=BASE_URL)

    messages = [
        {"role": "system", "content": "你是一个专业的编程助手。"},
        {"role": "user", "content": "什么是API网关？"},
    ]

    # 第一轮
    response = client.chat.completions.create(
        model="gpt-4o-mini",
        messages=messages,
        temperature=0.7
    )
    assistant_reply = response.choices[0].message.content
    print(f"助手：{assistant_reply}\n")

    # 第二轮（带上下文）
    messages.append({"role": "assistant", "content": assistant_reply})
    messages.append({"role": "user", "content": "能给我一个Python调用示例吗？"})

    response = client.chat.completions.create(
        model="gpt-4o-mini",
        messages=messages,
        temperature=0.7
    )
    print(f"助手：{response.choices[0].message.content}")


def list_models():
    """查看可用模型列表"""
    client = OpenAI(api_key=API_KEY, base_url=BASE_URL)

    models = client.models.list()
    print("可用模型列表：")
    for model in models.data:
        print(f"  - {model.id}")


if __name__ == "__main__":
    print("=" * 50)
    print("🦅 蓝鹰AI网关 Python 示例")
    print("=" * 50)

    # 运行基础对话
    basic_chat()

    # 取消注释以运行其他示例
    # streaming_chat()
    # multi_turn_chat()
    # list_models()
