---
name: skill-writing-mentor
description: 教授如何编写Lingma Skill，包括skill结构、最佳实践、常见模式。当用户想要学习skill开发、需要创建新的skill、或者询问skill编写技巧时使用此skill。提供从基础到高级的完整教程，并结合DeepAgents项目实战演示。
---

# Skill 编写导师

## 什么是Skill？

**Skill = 教学文档**：它是一个markdown文件，教会AI如何执行特定任务。

**类比理解**：
- Skill就像给AI的"操作手册"
- 你告诉AI："遇到这种情况，按照这个步骤做"
- AI读到skill后，就知道如何处理相关任务

**实际例子**：
```
没有skill时：
用户："帮我分析这个项目"
AI：（不知道从何下手，可能给出泛泛的回答）

有skill后：
用户："帮我分析这个项目"
AI：（读取skill，知道要按照架构→代码→技术的顺序分析）
```

---

## Skill的核心结构

### 最小可用Skill

每个skill必须包含：

```markdown
---
name: my-skill-name          # 必填：skill名称（小写+连字符）
description: 简短描述         # 必填：说明skill的作用和触发场景
---

# Skill标题

## 使用说明
这里是具体的 instructions...
```

### 完整目录结构

```
my-skill/
├── SKILL.md              # 必需：主文件（<500行）
├── reference.md          # 可选：详细参考文档
├── examples.md           # 可选：使用示例
└── scripts/              # 可选：辅助脚本
    └── helper.py
```

**存储位置**：
- **项目级**：`.lingma/skills/my-skill/`（团队共享）
- **个人级**：`~/.lingma/skills/my-skill/`（仅自己用）

---

## 编写Skill的黄金法则

### 法则1：Description是灵魂

**为什么重要**：AI通过description决定是否使用这个skill。

**差的description**：
```yaml
description: 帮助学习项目
# ❌ 太模糊，AI不知道什么时候用
```

**好的description**：
```yaml
description: 帮助学习和理解DeepAgents多智能体项目的架构、代码和技术细节。当用户询问项目结构、代码逻辑、技术原理或需要解释项目中的概念时使用此skill。提供详细的技术解析、代码walkthrough和架构图解。
# ✅ 具体说明了：做什么 + 何时用 + 提供什么
```

**写作模板**：
```
[动词] + [目标对象] + [具体内容]。当[触发场景1]、[触发场景2]或[触发场景3]时使用此skill。提供[输出内容1]、[输出内容2]。
```

**练习**：为"模拟面试"skill写description
```yaml
# 你的答案：
description: 基于DeepAgents项目进行模拟面试训练，提供面试题、评估回答质量、给出改进建议。当用户想要练习面试、准备技术面试、或者需要针对这个项目出面试题时使用此skill。涵盖架构设计、技术细节、故障排查和实战场景等多种题型。
```

### 法则2：简洁为王

**原则**：默认AI很聪明，只给它不知道的信息。

**对比**：
```markdown
# ❌ 啰嗦版（浪费token）
## PDF处理

PDF是一种便携式文档格式，广泛用于文档交换。要处理PDF文件，你需要使用专门的库。Python有很多PDF库，比如pypdf、pdfplumber、PyMuPDF等。我们推荐使用pdfplumber，因为它简单易用...

# ✅ 简洁版（直击要点）
## PDF处理

使用pdfplumber提取文本：
```python
import pdfplumber
with pdfplumber.open("file.pdf") as pdf:
    text = pdf.pages[0].extract_text()
```
```

**检查清单**：
- [ ] SKILL.md正文是否<500行？
- [ ] 每段话都有必要吗？
- [ ] 能删掉30%的内容而不影响理解吗？

### 法则3：渐进式披露

**核心思想**：把详细信息放在单独文件中，SKILL.md只保留关键信息。

**结构示例**：
```markdown
# DeepAgents项目学习导师

## 快速开始
[核心指令，300行以内]

## 进阶内容
- 详细API文档见 [reference.md](reference.md)
- 完整代码示例见 [examples.md](examples.md)
```

**好处**：
- AI首次加载时只读SKILL.md（节省token）
- 需要细节时才读取reference.md

### 法则4：提供具体示例

**原则**：示例比抽象描述更有用。

**对比**：
```markdown
# ❌ 抽象描述
"调用工具时要注意错误处理"

# ✅ 具体示例
## 工具调用示例

```python
@tool
def list_sql_tables() -> str:
    """查询数据库表名"""
    try:
        # 执行查询
        tables = execute_query("SHOW TABLES")
        return ",".join(tables)
    except Exception as e:
        return f"查询失败: {str(e)}"
```
```

---

## Skill编写实战：以DeepAgents为例

### 场景1：创建"项目学习助手"Skill

**需求分析**：
- 用户想系统学习DeepAgents项目
- 需要从架构→代码→技术的递进式指导
- 需要解答常见问题

**Step 1：设计Name和Description**
```yaml
name: deepagents-project-mentor
description: 帮助学习和理解DeepAgents多智能体项目的架构、代码和技术细节。当用户询问项目结构、代码逻辑、技术原理或需要解释项目中的概念时使用此skill。提供详细的技术解析、代码walkthrough和架构图解。
```

**Step 2：规划内容结构**
```markdown
# DeepAgents 项目学习导师

## 快速开始          ← 告诉用户怎么用
## 学习路径          ← 分阶段学习计划
## 代码分析方法      ← 具体的方法论
## 常见难点解析      ← 解决痛点
## 实践练习          ← 动手任务
## 学习资源索引      ← 参考资料
## 学习检查清单      ← 自测工具
## 常见问题FAQ       ← Q&A
```

**Step 3：填充内容（遵循简洁原则）**

```markdown
## 学习路径

### 第一阶段：理解整体架构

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
```

**Step 4：添加代码示例**

```markdown
### 数据流追踪法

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
```

**Step 5：提供检查清单**

```markdown
## 学习检查清单

### 基础理解
- [ ] 能画出完整的系统架构图
- [ ] 能解释主智能体和子智能体的区别
- [ ] 知道WebSocket和HTTP的不同应用场景

### 代码理解
- [ ] 能逐行解释run_deep_agent函数
- [ ] 明白asyncio.create_task的作用
- [ ] 知道LangGraph的状态如何传递
```

### 场景2：创建"模拟面试教练"Skill

**需求分析**：
- 用户需要准备技术面试
- 需要针对性的面试题和评估
- 需要多种练习模式

**Step 1：设计Name和Description**
```yaml
name: simulated-interview-coach
description: 基于DeepAgents项目进行模拟面试训练，提供面试题、评估回答质量、给出改进建议。当用户想要练习面试、准备技术面试、或者需要针对这个项目出面试题时使用此skill。涵盖架构设计、技术细节、故障排查和实战场景等多种题型。
```

**Step 2：设计多种练习模式**

```markdown
## 模拟面试流程

### 模式1：专项练习（推荐初学者）

**流程**：
1. 选择一个题型（如"架构设计题"）
2. 我出3-5道相关题目
3. 你逐题回答
4. 我评估每道题的回答质量，给出改进建议
5. 总结薄弱环节，提供学习建议

### 模式2：完整模拟面试（推荐面试前）

**流程**：
1. 设定面试时长（如30分钟）
2. 按难度递进出题（基础→中级→高级）
3. 模拟真实面试场景（追问、压力面试）
4. 最后给出综合评估和改进建议

### 模式3：快问快答（考前冲刺）

**流程**：
1. 连续出10-20道简答题
2. 每题限时1-2分钟回答
3. 快速判断对错，不详细展开
4. 最后统计正确率，标注薄弱点
```

**Step 3：建立评分标准**

```markdown
## 回答质量评估标准

### 评分等级

| 等级 | 标准 | 特征 |
|------|------|------|
| S (90-100) | 超出预期 | 回答全面、深入，能提出独到见解 |
| A (80-89) | 优秀 | 回答准确完整，有具体例子支撑 |
| B (70-79) | 合格 | 回答基本正确，但缺乏深度或细节 |
| C (60-69) | 勉强 | 回答有部分错误或不完整 |
| D (<60) | 不合格 | 回答错误或不理解问题 |
```

**Step 4：提供高频题库**

```markdown
## 高频面试题库

### 架构设计类（必考）

**Q1: 请画出DeepAgents的架构图并解释数据流转过程**

**参考要点**：
- 前端 → FastAPI → Main Agent → Subagents → Tools → 外部系统
- HTTP接口接收任务，WebSocket推送进度
- 主智能体负责任务分解，子智能体负责专业执行
```

---

## Skill编写的常见模式

### 模式1：教程模式（Tutorial Pattern）

**适用场景**：教用户完成某个任务

**结构**：
```markdown
# [任务名称]

## 前置条件
- 需要安装XX
- 需要准备YY

## 步骤1：[步骤名称]
[详细说明 + 代码示例]

## 步骤2：[步骤名称]
[详细说明 + 代码示例]

## 验证结果
[如何确认成功]

## 常见问题
- Q: ...
- A: ...
```

**示例**：DeepAgents项目学习导师就是教程模式

### 模式2：检查清单模式（Checklist Pattern）

**适用场景**：确保不遗漏关键步骤

**结构**：
```markdown
# [任务名称] 检查清单

开始前复制此清单，逐项勾选：

- [ ] 步骤1：XXX
- [ ] 步骤2：XXX
- [ ] 步骤3：XXX

## 详细说明

### 步骤1：XXX
[具体操作]

### 步骤2：XXX
[具体操作]
```

### 模式3：参考手册模式（Reference Pattern）

**适用场景**：提供API文档、配置说明

**结构**：
```markdown
# [主题] 参考手册

## API列表

### function_name(param1, param2)
**功能**：[简述]
**参数**：
- param1: [说明]
- param2: [说明]
**返回值**：[说明]
**示例**：
```python
result = function_name("arg1", "arg2")
```

## 配置项说明

| 配置项 | 类型 | 默认值 | 说明 |
|--------|------|--------|------|
| key1 | str | "" | 说明 |
```

### 模式4：决策树模式（Decision Tree Pattern）

**适用场景**：根据条件选择不同路径

**结构**：
```markdown
# [任务] 决策指南

## 第一步：确定任务类型

**需要处理PDF？** → 跳转到"PDF处理"章节
**需要处理Excel？** → 跳转到"Excel处理"章节

## PDF处理

**扫描件（图片）？** → 使用OCR方案
**可复制文本？** → 使用pdfplumber

### OCR方案
[具体步骤]

### pdfplumber方案
[具体步骤]
```

---

## Skill编写避坑指南

### ❌ 反模式1：Windows风格路径

```markdown
# 错误
scripts\helper.py

# 正确
scripts/helper.py
```

### ❌ 反模式2：太多选择

```markdown
# 错误（让用户困惑）
"你可以用pypdf，或者pdfplumber，或者PyMuPDF，或者..."

# 正确（给出默认推荐）
"使用pdfplumber提取文本。对于扫描件需要OCR时，改用pdf2image+pytesseract。"
```

### ❌ 反模式3：时效性信息

```markdown
# 错误（会过时）
"如果你是在2025年8月前做的，用旧API"

# 正确（用折叠区块）
## 当前方法
使用v2 API端点。

## 旧方法（已废弃）
<details>
<summary>v1 API（2025年8月前）</summary>
...
</details>
```

### ❌ 反模式4：术语不一致

```markdown
# 错误（混用术语）
"调用API端点" → "访问URL" → "请求路由"

# 正确（统一术语）
始终使用"API端点"
```

### ❌ 反模式5：模糊的skill名称

```yaml
# 错误
name: helper
name: utils
name: tools

# 正确
name: processing-pdfs
name: analyzing-spreadsheets
name: code-review-assistant
```

---

## Skill编写完整流程

### Phase 1：需求分析

**问自己**：
1. 这个skill解决什么问题？
2. 目标用户是谁？
3. 什么场景下会触发这个skill？
4. 期望的输出是什么？

**示例**（以DeepAgents项目学习为例）：
```
问题：新手不知道如何系统学习这个项目
用户：编程初学者，准备面试的开发者
触发：用户询问项目结构、代码逻辑、技术原理
输出：分阶段的学习计划、代码解析、难点解答
```

### Phase 2：结构设计

**画大纲**：
```
# Skill标题

## 快速开始          ← 入口
## 核心概念          ← 基础知识
## 实操步骤          ← 主要内容
## 常见问题          ← FAQ
## 进阶资源          ← 延伸阅读
```

### Phase 3：编写内容

**遵循原则**：
1. Description要具体且包含触发词
2. 正文控制在500行以内
3. 多用代码示例，少用抽象描述
4. 提供检查清单和自测题

### Phase 4：测试优化

**检查清单**：
- [ ] Description是否包含触发场景？
- [ ] SKILL.md是否<500行？
- [ ] 术语是否一致？
- [ ] 示例是否可运行？
- [ ] 文件引用是否只有一层深度？

**测试方法**：
```
1. 用这个skill处理实际任务
2. 观察AI是否正确理解和使用
3. 根据反馈调整内容和结构
```

---

## 实战练习：为你的项目创建Skill

### 练习1：创建"代码审查助手"

**需求**：帮助用户审查DeepAgents项目的代码质量

**你的任务**：
1. 设计name和description
2. 规划内容结构
3. 编写核心指令（<500行）

**参考答案**：
```yaml
name: code-review-assistant
description: 审查DeepAgents项目的代码质量，检查规范性、安全性和性能问题。当用户请求代码审查、pull request审核、或询问代码改进建议时使用此skill。提供具体的问题定位、修复建议和最佳实践参考。
```

```markdown
# 代码审查助手

## 快速开始

发送代码片段或文件路径，我会从以下维度审查：
- 代码规范性（命名、注释、格式）
- 安全性（SQL注入、路径遍历）
- 性能（异步使用、资源管理）
- 可维护性（职责分离、扩展性）

## 审查清单

### 规范性检查
- [ ] 函数名是否清晰（动词+名词）？
- [ ] 是否有docstring说明用途？
- [ ] 变量命名是否符合Python规范？

### 安全性检查
- [ ] SQL查询是否使用参数化？
- [ ] 文件路径是否做了校验？
- [ ] 敏感信息是否硬编码？

### 性能检查
- [ ] I/O操作是否异步？
- [ ] 是否有不必要的同步阻塞？
- [ ] 资源是否正确释放（finally）？

## 常见问题模式

### 问题1：同步阻塞
```python
# ❌ 错误
@app.post("/api/task")
def run_task(request):
    result = run_deep_agent(...)  # 阻塞30秒

# ✅ 正确
@app.post("/api/task")
async def run_task(request):
    asyncio.create_task(run_deep_agent(...))
    return {"status": "started"}
```
```

### 练习2：创建"故障排查向导"

**需求**：帮助用户诊断和修复DeepAgents项目的常见问题

**你的任务**：完成这个skill的设计

**提示结构**：
```markdown
# 故障排查向导

## 快速诊断

描述你遇到的问题，我会帮你定位：
- "PDF生成失败" → 跳转到PDF问题章节
- "WebSocket断开" → 跳转到连接问题章节
- "AI循环调用" → 跳转到循环问题章节

## PDF生成失败

### 症状1：PDF文件为空
**可能原因**：
1. Markdown文件本身就是空的
2. weasyprint依赖缺失
3. CSS样式问题

**排查步骤**：
1. 检查Markdown内容：`cat output/session_xxx/report.md`
2. 手动测试转换：`python -c "from weasyprint import HTML; HTML('report.md').write_pdf('test.pdf')"`
3. 查看错误日志

### 症状2：转换报错
[具体解决方案]
```

---

## Skill高级技巧

### 技巧1：使用表格提高可读性

```markdown
## 技术对比

| 特性 | HTTP | WebSocket |
|------|------|-----------|
| 通信方式 | 单向 | 双向 |
| 连接保持 | 短连接 | 长连接 |
| 适用场景 | 请求-响应 | 实时推送 |
```

### 技巧2：使用折叠区块隐藏细节

```markdown
## 高级配置

<details>
<summary>点击展开详细配置说明</summary>

```yaml
advanced_setting:
  option1: value1
  option2: value2
```

</details>
```

### 技巧3：提供可复制的代码模板

```markdown
## 快速开始模板

复制以下代码到你的项目：

```python
from agent.main_agent import run_deep_agent

async def main():
    result = await run_deep_agent(
        task_query="你的任务",
        session_id="session_123"
    )
```
```

### 技巧4：使用流程图说明复杂逻辑

```markdown
## 执行流程

```
用户请求
  ↓
FastAPI接收
  ↓
后台执行(asyncio.create_task)
  ↓
主智能体分析
  ├─ 需要查数据库 → 调用数据库助手
  ├─ 需要搜网络 → 调用搜索助手
  └─ 直接回答 → 生成回复
  ↓
推送结果(WebSocket)
```
```

---

## Skill评估标准

### 优秀的Skill特征

1. **Discovery友好**：Description具体，AI容易发现
2. **Concise**：内容精炼，无冗余信息
3. **Actionable**：提供可执行的步骤和示例
4. **Complete**：覆盖主要场景和边界情况
5. **Maintainable**：结构清晰，易于更新

### 评分自查表

| 维度 | 检查项 | 得分 |
|------|--------|------|
| Description | 是否包含触发场景？ | /10 |
| 结构 | 是否有清晰的层次？ | /10 |
| 示例 | 是否有可运行的代码？ | /10 |
| 简洁性 | 是否<500行且无冗余？ | /10 |
| 实用性 | 能否解决实际问题？ | /10 |

**总分≥40分**：合格的Skill  
**总分≥45分**：优秀的Skill

---

## 下一步行动

现在你已经学会了如何编写Skill，接下来：

1. **实践**：为DeepAgents项目创建一个你需要的Skill
2. **迭代**：使用后根据反馈优化
3. **分享**：把好的Skill分享给团队

**想让我帮你创建具体的Skill吗？** 告诉我：
- 你想解决什么问题？
- 目标用户是谁？
- 期望的输出是什么？

我会带你一步步完成Skill的编写！
