# 公文排版与公文格式检查 · RedMast（`dsh-gongwen-official-document-format-redmast`）

在 DeepSeek Harness 里把草稿（.md、.txt、.docx）排成 GB/T 9704-2012 党政机关公文格式，或检查已有的 .docx 并逐项列出不合规处。

- A4 纸，天头 37mm、订口 28mm，用 Word 文档网格排成每面 22 行、每行 28 字
- 红色发文机关标志和分隔线、发文字号、标题与层次字体、署名和成文日期、版记粗细分隔线、“— 1 —”单双页页码
- 排完回读，按条款号逐项校验；要看版面才能判断的位置类项目标“需人工核对”
- 草稿在本机解析和生成；模型确认段落角色时只看到打码后的段落开头。不附带字体。

官网：https://zhiyuanv.com/redmast.html
