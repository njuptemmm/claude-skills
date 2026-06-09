# claude-skills

[njuptemmm](https://github.com/njuptemmm) 的 [Claude Code](https://claude.com/claude-code) skill 集合。

## 📦 Skill 列表

| Skill | 用途 | 平台 | 状态 |
|-------|------|------|------|
| [oj-reviewer](skills/oj-reviewer/) | codefun2000.com OJ 代码自动 review + 错题本归档 | Windows / C++ | ✅ Stable |

> 持续更新中。

## 🛠 安装

```bash
git clone https://github.com/njuptemmm/claude-skills.git
cp -r claude-skills/skills/oj-reviewer ~/.claude/skills/
```

Windows PowerShell：

```powershell
git clone https://github.com/njuptemmm/claude-skills.git
Copy-Item -Recurse claude-skills/skills/oj-reviewer $HOME/.claude/skills/
```

安装完**重启 Claude Code** 让 skill 被识别。卸载直接删 `~/.claude/skills/<skill-name>/` 目录即可。

## 📁 仓库结构

```
claude-skills/
├── README.md                      ← 本文件
├── LICENSE                        ← MIT
└── skills/
    └── oj-reviewer/
        ├── SKILL.md               ← skill 入口（被 Claude 加载）
        ├── meta.json
        ├── README.md              ← 单 skill 详细文档
        ├── references/
        └── scripts/
```

## 🤝 贡献

Issue / PR 欢迎。新增 skill 请遵循 [Anthropic skill-creator 规范](https://github.com/anthropics/skills)：

- `SKILL.md` frontmatter 只允许 `name` 和 `description`
- skill 目录内不建议塞 `README.md`（本仓库的单 skill README 是 hub 视角的文档，未被 SKILL.md 引用，不会被 Claude 加载到上下文）
- 详细资料放 `references/`，可执行代码放 `scripts/`，模板/素材放 `assets/`

## License

MIT
