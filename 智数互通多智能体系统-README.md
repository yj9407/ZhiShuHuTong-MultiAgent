# 智数互通多智能体系统

## 项目背景

行业调研或报告撰写通常需要：搜索网络信息、查询内部数据库、翻阅知识库文档、汇总写成报告。每步都要切不同系统，重复劳动多、耗时长。

## 解决方案

搭建了一个多智能体系统，通过 1 主 3 从的分层架构，实现多源信息自动检索与结构化报告生成。用户提交需求后，系统自动调度多个 Agent 并行工作，合并结果输出为 MD/PDF 报告。

## 核心实现

**架构设计（1 主 Agent + 3 子 Agent）：**

- **主 Agent**：负责任务拆解、子 Agent 调度、多路结果合并去重与报告生成
- **网络搜索 Agent**：通过 Tavily API 实时检索互联网信息
- **数据库查询 Agent**：封装 MySQL 查询工具链，子 Agent 通过工具访问数据
- **知识库检索 Agent**：对接 RAGFlow，检索企业内部文档知识

**关键设计：**

- **子 Agent 并行执行**：三路检索互不依赖，总耗时约等于最慢一路，任一 Agent 失败不影响其他路
- **WebSocket 实时进度推送**：每个 Agent 节点的运行状态实时推送到前端，整个处理过程可视化
- **ContextVar 协程级请求隔离**：每个 WebSocket 连接拥有独立上下文，高并发下数据不串扰
- **YAML 外置化提示词管理**：Agent 系统提示词集中管理，支持动态上下文注入，修改无需改代码
- **多格式文件支持**：支持 TXT/MD/PDF/DOCX/Excel/图片 6 种格式上传作为参考材料

## 技术栈

| 分类 | 技术 |
|------|------|
| Agent 框架 | DeepAgents, LangGraph |
| 后端框架 | FastAPI, WebSocket |
| 网络搜索 | Tavily Search API |
| 知识库检索 | RAGFlow |
| 数据库 | MySQL |
| 报告导出 | MD / PDF 自动生成 |
| 并发隔离 | ContextVar |
| 提示词管理 | YAML 外置化 |

## 最终效果

- 支持三路信息并行检索与自动报告生成，全流程链路自动化
- 每个 Agent 节点的运行状态实时可视化监控
- ContextVar 协程级隔离保障高并发数据安全

## 快速启动

```bash
# 环境要求：Python 3.12+, MySQL 8.0+

cd deepseekpro
uv sync
# 修改 conf/config.yaml —— 填 Tavily API Key / 数据库连接 / RAGFlow 地址
uv run python main.py                    # 启动服务 :8000
```

WebSocket 连接 `ws://localhost:8000/ws/query` 发送查询，实时接收进度推送。

## 作者

李曜均 · 19120595422@163.com
