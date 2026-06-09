---
name: oj-reviewer
description: codefun2000.com OJ 题目代码审查 skill。当用户给出 codefun2000.com/ide/P{编号} 形式的题目链接，或要求审查 OJ 答案、检查算法题解、review 竞赛代码、解析 OJ 题目时使用。会自动解析 URL 提取题号、拉取题面、对照答案代码进行评审。触发词：「审查这道题」「OJ review」「codefun」「P{编号}」「帮我看这道题的代码」「这个题解对不对」。
---

## 配置（使用前请确认）

| 配置项 | 取值来源（优先级从高到低） | 说明 |
|--------|----------------------------|------|
| 代码仓库根目录 | ① 用户本轮明确给出的路径<br>② 环境变量 `OJ_CODE_REPO`<br>③ **询问用户**（无默认值，禁止猜测） | 学生 OJ 代码所在目录 |
| 归档目录 | `<代码仓库根目录>\notebook` | 单题报告 + 错题本索引存放处，不存在则自动创建 |
| 题目网站 URL 模式 | `https://codefun2000.com/ide/P{编号}` | 平台地址 |
| 答案代码语言 | C++ | 当前仅支持 C++ |
| 操作系统 | Windows | `scripts/find_student_code.ps1` 依赖 PowerShell |

**首次使用强制确认流程**：

执行步骤 3 前，按上表优先级解析「代码仓库根目录」：
- 命中 ① 或 ② → 直接使用，跳过追问
- 仅剩 ③ → 必须向用户提问「你的 OJ 代码仓库根目录是？」，**不要**用任何默认路径试探。拿到答复后建议用户 `setx OJ_CODE_REPO "<路径>"` 永久保存，避免下次再问。

## 工作流

收到用户提供的 codefun2000.com URL 后，按以下流程执行。

### 1. 解析 URL

运行 `scripts/parse_url.py <URL>` 提取题目编号。例：`P1556`。
若返回空或报错，按 `references/error-handling.md` §1 处理。

### 2. 抓取题目页面

**优先使用 `browser` agent（通过 Chrome）抓取**，利用已登录状态穿透会员墙获取完整内容。

**降级方案**：browser agent 不可用时，使用 `web_fetch` 抓取（参数 `as_markdown=true`）。

**最终回退**：以上均失败，使用 `web_search` 搜索 `codefun2000 P{编号} 题解`。

详细回退链和处理见 `references/error-handling.md` §2。

从页面中提取：题目描述（含输入/输出和约束）、样例数据、官方题解思路。**不抓取官方答案代码**，基于题解思路自行推导。

### 3. 搜索学生代码

按配置表优先级解析「代码仓库根目录」（必要时先向用户确认），随后运行：

```
scripts/find_student_code.ps1 -ProblemId "P{编号}" -RepoPath "<解析得到的根目录>"
```

- 返回路径 → 继续步骤 4
- 返回空 → 告知用户无对应代码，仅输出题目分析和官方题解
- 其他异常 → 按 `references/error-handling.md` §4 处理

### 4. 读取学生代码

使用 `read_text` 读取步骤 3 返回的文件路径。编码异常按 `references/error-handling.md` §5 处理。

### 5. 生成分析报告

按 `references/report-template.md` 中的模板生成 Markdown 报告。

核心原则：
- 在学生代码基础上修改，尽量保留学生的变量名、数组命名风格
- 对学生使用不当的数据结构，明确指出问题并推荐正确的数据结构
- 分析时基于题解思路自行推导正确解法

### 6. 输出报告

直接在对话中输出 Markdown 报告，不额外保存文件。

### 7. 等待用户更正指令

报告输出后等待用户反馈，支持的更正类型和对应处理见 `references/error-handling.md` §6。

### 8. 归档

当用户明确表示本次分析结束（"可以了""就这样""没问题了"等），按 `references/archive-template.md` 执行**双写归档**：单题完整报告写入 `<归档目录>/P{编号}.md`，错题本索引行追加到 `<归档目录>/mistakes.md`（mistakes.md 不存在则先建表头）。随后等待下一次请求。
