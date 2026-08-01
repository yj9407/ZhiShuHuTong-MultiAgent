# 智数互通 — 多智能体信息检索与自动报告生成系统

> 1 主 Agent + 3 子 Agent 分层架构，多源并行检索，自动生成结构化报告。

## 项目概述

面向行业调研与报告撰写的多智能体系统。用户提交需求后，主 Agent 自动拆解任务、调度 3 个子 Agent 分别进行网络搜索、数据库查询和知识库检索，合并结果后生成 MD/PDF 格式的结构化报告，全流程工具调用可视化监控。

## 核心亮点

- **1 主 + 3 子 Agent 分层架构**：主 Agent 负责任务调度与报告生成，网络搜索/数据库查询/知识库检索三个子 Agent 并行工作
- **WebSocket 实时进度推送**：每个子 Agent 的运行状态、工具调用过程实时推送到前端，全程可见
- **ContextVar 协程级请求隔离**：每个 WebSocket 连接独立上下文，高并发下数据不串扰
- **三路信息并行检索**：网络 + 数据库 + 知识库三路互不依赖，总耗时约等于最慢一路，任一失败不影响其他路
- **多格式文件支持**：支持 TXT/MD/PDF/DOCX/Excel/图片 6 种格式上传作为参考材料
- **YAML 外置化提示词管理**：Agent 系统提示词集中管理，支持动态上下文注入，修改无需改代码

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

## 架构设计

```
用户提交需求
  ↓
主 Agent（任务拆解、调度、合并、报告生成）
  ├──→ 网络搜索 Agent（Tavily 实时检索互联网）
  ├──→ 数据库查询 Agent（MySQL 工具链封装查询）
  └──→ 知识库检索 Agent（RAGFlow 内部文档检索）
  ↓（三路并行，WebSocket 实时推送进度）
合并去重 → 结构化报告（MD/PDF）→ 返回前端
```

## 最终效果

- 支持三路信息并行检索与自动报告生成，全流程链路自动化
- 每个 Agent 节点的运行状态实时可视化监控
- ContextVar 协程级隔离保障高并发数据安全
- 一条 WebSocket 连接完成从查询到报告生成的全部交互

## 快速启动

```bash
# 环境要求：Python 3.12+, MySQL 8.0+

cd deepseekpro && uv sync

# 修改 conf/config.yaml —— 填写 Tavily API Key / 数据库连接 / RAGFlow 地址
uv run python main.py                              # 启动服务 :8000
```

WebSocket 连接 `ws://localhost:8000/ws/query` 发送查询，实时接收进度推送。

## 作者

李曜均 · 19120595422@163.com
