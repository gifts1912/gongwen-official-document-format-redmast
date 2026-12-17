# Official Document Format & Gongwen · RedMast

Official document format and gongwen check: turn a Markdown or Word draft into the GB/T 9704 layout with masthead, document number, imprint and page numbers, or check an existing .docx clause by clause. Files are parsed locally.

## Features

- Turn a draft into a GB/T 9704 .docx with masthead, document number and imprint
- Apply standard fonts, sizes, the 22-line by 28-character grid and page margins
- Re-read the output or any existing .docx and list each clause that still fails
- Save your organization's masthead, number prefix and imprint once and reuse them
- Files are parsed and generated locally; only needed snippets go to your model

# 公文排版与公文格式检查 · RedMast

把草稿排成 GB/T 9704-2012《党政机关公文格式》的“文件格式”docx，或者检查一份已有的 docx，按条款逐项列出不合规的地方。
可以在 DeepSeek Harness（右侧栏页面、`/redmast` 指令、技能）、Claude Code、Cursor、Codex 里用，也可以直接用命令行或本机页面。

## 能做什么

- **排版**：输入 Markdown、纯文本或 Word 草稿（.md / .txt / .docx），生成一个新的 .docx，草稿本身不动。扫描件、PDF、图片即使改成这些扩展名也会直接报错，不会排版。
  - A4 纸，天头 37mm、订口 28mm，版心 156mm × 225mm；用 Word 的文档网格排成每面 22 行、每行 28 字（`linePitch=579`、`charSpace=-850`）。
  - 版头：份号、密级、紧急程度、红色发文机关标志（距版心上边缘 35mm，名称长时自动缩小字号）、发文字号（自动改成 `〔2026〕7号` 的写法）、签发人、红色分隔线。
  - 主体：2 号小标宋标题、主送机关、3 号仿宋正文，一至四级层次依次用黑体、楷体、仿宋、仿宋；附件说明；署名和成文日期按“盖章 / 不盖章”两套规则定位；附注；附件另面编排。
  - 版记：抄送、印发机关和印发日期，首末粗线、中间细线，贴在版心底部；按版面估算决定放在本页、下一个偶数页，还是先空一页再排（可用“单面印刷”改为就放最后一页）。
  - 页码：4 号宋体“— 1 —”，单页居右空一字、双页居左空一字。
  - 常见写法自动规范化并逐条列出：方括号和“第”字的发文字号、成文日期和印发日期的汉字或带横线写法（正文里的日期不改字，排版结果的提醒里会点出“2026-12-10”这类写法）、标题末尾的句号、主送机关的半角冒号、抄送末尾缺句号、附件名称后的标点。
- **检查**：读一份已有的 .docx，约 30 项逐项对照条款（纸张、页边距、行数字数、字体字号、颜色、发文字号、红线、标题、主送、层次、日期、版记、页码……），每项给出条款号、要求、实际值和位置。要修就把它当草稿再排一次，结果里有修复前后对照。
- **字体**：查本机有没有方正小标宋简体、仿宋_GB2312、黑体、楷体_GB2312、宋体，缺了给出可用的替代；也可以改用“Windows 常见字体”方案（仿宋、楷体）。RedMast 不附带、不下载字体。
- **单位模板**：把发文机关标志、发文字号前缀、署名、抄送、印发机关存成模板（`~/.redmast/templates`），以后只填序号。

## 隐私

文件在本机解析和生成；只把必要的片段交给你正在用的模型。规则拿不准某段是标题还是署名时，智能体看到的是打码后的段落开头（手机号、电话、邮箱、身份证号、银行卡号会被替换），它的判断要逐字引用原文，RedMast 核对过才采用。RedMast 自己不调用任何模型接口。

## 要注意

- 检查结果是参考，需人工复核。“发文机关标志距版心 35mm”“版记在最后一面”这类要看实际页面的项目标为“需人工核对”，请在 Word 或 WPS 里打开确认。
- 不生成印章，不改写公文内容；只做“文件格式”，信函、命令、纪要格式暂不支持。
- 正式发文前请在装有标准字体的电脑上打开核对；缺字体时 Word / WPS 会用别的字体显示，版面可能变化。

## 命令行

```sh
redmast analyze 草稿.md                    # 每段认成了什么，哪些需要确认
redmast format 草稿.md --issuer "示例市人民政府办公室文件" --doc-number "示政办发〔2026〕7号"
redmast format 草稿.md --template 办公室 --seq 9      # 用单位模板，发文字号按今年第 9 号
redmast check 已有公文.docx --strict      # 有不符合项时退出码为 1
redmast fonts
redmast template save --name 办公室 --issuer "示例市人民政府办公室文件" --doc-prefix 示政办发 --signature "示例市人民政府办公室"
redmast serve                              # 本机页面（只监听 127.0.0.1）
```

本机页面的“一键示例”（地址加 `?demo=1`）是随包的虚构公文草稿。

没有 Pro 时可以免费处理 5 份自己的公文，无需登录：同一份公文两小时内排版、改要素重排、检查都算同一次，内置示例不计次。用完后处理新公文需要 Pro（¥19.9 终身买断，海外 $5，7 天无理由退款）：页面直接显示微信收款码，付款后立即开通，之后可以绑定邮箱。那时示例仍能看到完整的规范化记录、前后对照和检查清单，只是不能下载排好的 docx。

各命令加 `--json` 输出结构化结果。草稿里的要素也可以写在 Markdown 开头的 front matter 里（`发文机关标志`、`发文字号`、`签发人`、`抄送`、`印发机关`、`印章` 等）。

## MCP 工具

| 工具 | 作用 |
|---|---|
| `analyze_gongwen_draft` | 认要素，返回每段角色和打码后的片段，标出需要确认的段落 |
| `format_gongwen` | 排版并写出新 docx；`roles` 里是带逐字引用的角色判断 |
| `check_gongwen` | 检查已有 docx，逐项清单 |
| `check_gongwen_fonts` | 查本机公文字体 |
| `save_unit_template` / `list_unit_templates` | 单位模板 |
| `open_redmast` | 打开本机页面 |

## Install

### DeepSeek Harness

```bash
dsh plugin --profile web add dsh-gongwen-official-document-format-redmast
```

### Claude Code, Codex and Cursor

```bash
npx -y gongwen-official-document-format-redmast-mcp@latest install
```

The same program also runs as `redmast mcp` after install. Files stay on this computer.

## Example

Open the product page for a worked example and the current version: https://zhiyuanv.com/redmast.html

```bash
redmast --help
```
