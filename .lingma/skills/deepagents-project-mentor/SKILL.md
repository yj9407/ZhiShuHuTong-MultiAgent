---
name: deepagents-project-mentor
description: 帮助学习和理解DeepAgents多智能体项目的架构、代码和技术细节。当用户询问项目结构、代码逻辑、技术原理或需要解释项目中的概念时使用此skill。提供详细的技术解析、代码walkthrough和架构图解。
---

# DeepAgents 项目学习导师

## 快速开始

告诉我你想了解的具体方面：
- "解释主智能体的工作流程"
- "数据库查询助手是怎么实现的？"
- "WebSocket监控机制的原理是什么？"
- "帮我分析这段代码的作用"

## 学习路径

### 第一阶段：理解整体架构（1-2天）

**目标**：掌握项目的宏观结构和核心组件

**学习内容**：
1. 项目目录结构和分层设计（agent/api/tools）
2. 主智能体与子智能体的协作关系
3. 数据流转全过程（从用户输入到文件生成）
4. 核心技术栈（LangGraph、FastAPI、WebSocket）

**关键问题自测**：
- [ ] 能说清楚为什么需要多智能体而不是单一大模型？
- [ ] 知道output和updated目录的区别吗？
- [ ] 理解WebSocket相比HTTP的优势吗？

### 第二阶段：深入核心代码（3-5天）

**目标**：逐行理解关键代码的实现逻辑

**重点文件**：
1. `agent/main_agent.py` - 主智能体执行流程（163行核心代码）
2. `api/server.py` - FastAPI接口和WebSocket管理
3. `api/monitor.py` - 实时监控推送机制
4. `tools/db_tools.py` - 数据库工具实现示例

**学习方法**：边读代码边问自己：
- 这个函数的输入是什么？
- 它做了什么处理？
- 返回什么结果？
- 为什么要这样设计？

### 第三阶段：关键技术深挖（5-7天）

**目标**：掌握项目中的核心技术点

**技术专题**：
1. **LangGraph状态管理**：StateGraph工作原理、Checkpointer作用
2. **异步编程模式**：asyncio.create_task vs await、事件循环管理
3. **安全机制**：路径遍历攻击防护、并发控制、异常处理
4. **监控推送系统**：单例模式ToolMonitor、消息推送流程

## 代码分析方法

### 方法1：自上而下法

从入口开始追踪：
```
用户请求 → /api/task → run_deep_agent → main_agent.astream 
→ 子智能体调用 → 工具执行 → 结果返回
```

### 方法2：功能模块法

按功能分组学习：
- **智能体层**：main_agent.py + subagents/
- **接口层**：server.py + monitor.py + context.py
- **工具层**：db_tools.py + tavily_tool.py + ragflow_tools.py

### 方法3：数据流追踪法

跟踪一个完整请求的数据变化：
```python
# 1. 用户输入
query = "查销量最好的空调"

# 2. 构建消息
messages = [{"role": "user", "content": query}]

# 3. LangGraph执行
for chunk in main_agent.astream({"messages": messages}):
    print(chunk)  # 观察每一步的状态变化

# 4. 最终输出：Markdown文件 + PDF文件
```

## 常见学习难点解析

### 难点1：LangGraph的循环执行

**问题**：AI如何决定什么时候停止调用工具？

**解答**：
```python
# LangGraph的ReAct循环
model节点 → 判断是否有tool_calls
  ├─ 有 → 执行tools节点 → 回到model节点
  └─ 无 → 结束循环，返回最终答案

# 终止条件
if not last_msg.tool_calls and last_msg.content:
    monitor.report_task_result(last_msg.content)  # AI给出了最终答案
```

### 难点2：ContextVars的使用

**问题**：为什么不直接用全局变量？

**解答**：
```python
# 全局变量的问题：多用户会冲突
global_session_dir = "/output/session_123"  # 用户A设置
global_session_dir = "/output/session_456"  # 用户B覆盖！❌

# ContextVars：线程隔离
session_dir_token = set_session_context("/output/session_123")  # 用户A
session_dir_token = set_session_context("/output/session_456")  # 用户B ✅

# 在工具函数中获取
def some_tool():
    current_dir = get_session_context()  # 自动获取当前会话的目录
```

### 难点3：WebSocket消息推送

**问题**：后端怎么知道推送到哪个前端连接？

**解答**：
```python
# 1. 建立连接时绑定thread_id
@app.websocket("/ws/{thread_id}")
async def websocket_endpoint(websocket, thread_id):
    await manager.connect(websocket, thread_id)

# 2. 推送时指定thread_id
def _emit(self, event_type, message):
    thread_id = get_thread_context()
    await self.websocket_manager.send_to_thread(payload, thread_id)
```

## 实践练习

### 练习1：添加日志调试

在关键位置添加日志，观察执行流程：
```python
# agent/main_agent.py
async for chunk in main_agent.astream(...):
    print("=" * 50)
    print(f"当前节点: {list(chunk.keys())}")
    for node_name, state in chunk.items():
        if "messages" in state:
            last_msg = state["messages"][-1]
            print(f"消息类型: {last_msg.type}")
            print(f"内容预览: {str(last_msg.content)[:100]}")
```

### 练习2：手动调用工具

独立测试工具函数：
```bash
# 测试数据库工具
python -c "from tools.db_tools import list_sql_tables; print(list_sql_tables.invoke({}))"

# 测试文件生成工具
python -c "from tools.markdown_tools import generate_markdown; print(generate_markdown.invoke({'filename': 'test.md', 'content': '# 测试'}))"
```

### 练习3：修改Prompt观察效果

尝试修改提示词，观察AI行为变化：
```yaml
# prompt/prompts.yml
sub_agents:
  db:
    system_prompt: |
      你是一个专业的数据库查询助手。
      【重要】最多执行3次SQL查询，如果还没找到答案，直接告知用户信息不足。
```

## 学习资源索引

### 关键代码文件
```
agent/
├── main_agent.py          # 主智能体（必读）
├── prompts.py             # 提示词加载
└── subagents/
    ├── database_query_agent.py    # 数据库助手
    ├── network_search_agent.py    # 网络搜索助手
    └── knowledge_base_agent.py    # 知识库助手

api/
├── server.py              # FastAPI服务（必读）
├── monitor.py             # 监控推送（必读）
└── context.py             # 上下文管理

tools/
├── db_tools.py            # 数据库工具示例
├── markdown_tools.py      # 文件生成工具
└── pdf_tools.py           # PDF转换工具
```

### 配置文件
- `.env` - 环境变量配置
- `prompt/prompts.yml` - 提示词配置
- `项目完全掌握指南.md` - 完整学习手册（1744行）

## 学习检查清单

完成以下任务来验证你的理解：

### 基础理解
- [ ] 能画出完整的系统架构图
- [ ] 能解释主智能体和子智能体的区别
- [ ] 知道WebSocket和HTTP的不同应用场景
- [ ] 理解为什么工具返回值必须是字符串

### 代码理解
- [ ] 能逐行解释run_deep_agent函数
- [ ] 明白asyncio.create_task的作用
- [ ] 知道LangGraph的状态如何传递
- [ ] 理解ContextVars的线程隔离机制

### 技术深度
- [ ] 能解释ReAct模式的执行流程
- [ ] 知道如何防止路径遍历攻击
- [ ] 理解单例模式在monitor中的应用
- [ ] 能说明checkpointer的作用

### 实践能力
- [ ] 能独立添加一个新的子智能体
- [ ] 能调试WebSocket连接问题
- [ ] 能优化数据库查询性能
- [ ] 能处理AI循环调用工具的bug

## 常见问题FAQ

**Q: 我应该从哪里开始学习？**  
A: 先阅读"项目完全掌握指南.md"的第1-3章，理解整体架构，然后对照源码看第5章的代码拆解。

**Q: 看不懂LangGraph的代码怎么办？**  
A: 先跳过LangGraph的内部实现，关注它的输入（messages）和输出（chunk），把它当作黑盒使用。等熟悉整体流程后再深入学习。

**Q: 如何验证我真的理解了？**  
A: 尝试向别人解释这个项目，或者写一篇技术博客。如果你能清晰地讲给别人听，说明你真的懂了。

**Q: 遇到不懂的代码该怎么办？**  
A: 
1. 先看函数名和docstring理解用途
2. 看函数的输入参数和返回值
3. 在关键位置加print调试
4. 查阅相关技术文档（LangGraph、FastAPI等）

## 下一步建议

完成基础学习后，你可以：
1. 使用 `simulated-interview-coach` skill 进行模拟面试
2. 尝试扩展项目功能（添加新的子智能体）
3. 优化现有代码的性能
4. 撰写技术博客分享你的学习心得

记住：**动手实践是最好的学习方式**。不要只是看代码，要运行它、修改它、调试它。
