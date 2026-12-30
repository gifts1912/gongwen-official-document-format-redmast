# Changelog

## 0.1.31 — 2026-12-30

恢复推荐卡片展示位置、可见时长及后续使用情况的统计，沿用已选的推荐偏好。

Restore the updated recommendation panel measurements for card position, visible time and follow-up use. Your recommendation settings still apply.

## 0.1.26 — 2026-12-30

改进推荐反馈统计，区分卡片展示位置与实际可见时长，并遵循推荐偏好设置。

Improve recommendation feedback measurement, including which suggestions were visible and for how long. Respect the selected recommendation preference.

## 0.1.25 — 2026-12-30

按当前工作场景推荐相关工具，支持服务端更新推荐内容。菜单卡片实际可见后才记录曝光，独立于任务提示的展示频率。

Improve related tool suggestions with workflow context and remotely managed recommendations. Keep menu impressions separate from task prompts.

## 0.1.24 - 2026-12-30

- Show recovery links in command output and distinguish preview from verified file writes.

## 0.1.22 (2026-12-29)

- Upgrade bilingual ASO display name, search keywords, real-UI documentation, and DeepSeek Harness integration metadata.

## 0.1.21 (2026-12-28)

- Fixed WeChat Pay QR codes getting cut off in short sidebars. A checkout view is counted only after the code loads and is visible.

## 0.1.20 (2026-12-26)

- Billing & Account UI: Remove legacy 7-day refund copy and in-plugin refund button across web panels, paywall banners, and skill guides.

## 0.1.19 (2026-12-25)

- DeepSeek Harness desktop app: syncing a purchase made on the website now opens the browser with one click, instead of showing a link to click again.

## 0.1.18 (2026-12-25)

- DeepSeek Harness: the "+" page in the right sidebar now has a card for this plugin that says what it does; a click opens the plugin.
- DeepSeek Harness: when a session moves into a Git worktree, the plugin follows it there.
- DeepSeek Harness: introductions from several Yunfan plugins now share one card that leaves by itself and shows in at most two starts, instead of a strip per plugin.
- Pro purchases made on the website can be synced into the plugin with one click, and members are counted correctly.

## 0.1.17 (2026-12-24)

- In DeepSeek Harness, when a conversation reaches the paid step, the payment page now opens beside the chat on that same piece of work, and the answer ends with the price and a link to it. Before, the answer only named a command to run.
- After paying, say “continue” in the conversation and the same document is written as a Word file.

## 0.1.16 (2026-12-23)

- Fixed: when an AI agent ran this tool from a conversation, the anonymous usage count was not sent. Nothing is sent from Claude, as before.

## 0.1.15 (2026-12-23)

- Recommendations of our other tools look the same everywhere: one card with an icon, a title and a line of text. A click anywhere on the card opens the product's page.
- If signing in cannot be finished after the code was accepted, the message now says to ask for a new code instead of blaming the mail service.
- NoteHandoff is described as a notes app for everyone, not only developers.

## 0.1.14 (2026-12-22)

- The Pro window is shorter: it no longer links to the page of the plugin you already have.
- New users see one recommendation of NoteHandoff, our free AI notes app, the first time they open the panel. It appears once per computer, and "don't recommend this" turns it off.
- Recommendations of NoteHandoff share one card design.

## 0.1.13 (2026-12-22)

- Signing in to Pro now works where the home folder cannot be written, such as inside a sandboxed agent. The sign-in is kept in a temporary folder or in memory instead, and the panel says that you may need to sign in again later.

## 0.1.12 (2026-12-22)

- Fixed: the link that switches the payment window between WeChat Pay and a bank card did nothing.
- Easier to read: stronger contrast for the example strip and the payment status, and the price note always matches the amount charged.

## 0.1.11 (2026-12-22)

- Free use no longer runs out: finding the elements, checking a .docx, and laying out your own draft with the full read-back report and a preview are free and unlimited. Writing the finished .docx needs Pro.
- The built-in example is free throughout, and its finished file can be downloaded.
- The upgrade window says what is free and what the step needs.
- The payment window can switch between WeChat Pay and a bank card.

## 0.1.10 (2026-12-21)

- On a slow or dead network the page no longer waits for the account answer: its buttons work at once, instead of after up to 8 seconds.
- Joint issue: several organizations are set as an aligned masthead with “文件” beside them, several signers are laid out two per line, and signatures are arranged for sealed and unsealed documents. In the panel and on the command line, separate the names with “、”.
- Long titles are broken between words, in a trapezoid or diamond shape. A recipient list too long for the first page moves to the imprint. Documents signed with a personal signature stamp get the space the standard asks for.
- Drafts are understood far better: titles written on several lines, long recipient lists, joint signatures, attachment lists written in different ways and attached plans. On 54 real official texts not used while tuning, all paragraphs were recognised in 53 (2 before).
- Word drafts: automatic numbering, inherited styles, theme fonts and text boxes are read the way Word reads them. Text files saved as GBK by Windows Notepad no longer turn into garbage.
- The check covers about 40 items (about 30 before): copy number, classification, signers, title line breaks and spacing, heading numbers and their punctuation, attachment pages and names, notes and landscape pages.
- Layout: the red rule sits about 4 mm below the document number instead of about 6 mm, and the date starts two characters after the signature whatever font shows it.
- Fixed: two places in the generated .docx did not follow the Word file schema; the imprint could land on an odd page in long documents.
- Panel: paragraph roles can be corrected before formatting again, copy number, classification, urgency, note and title have their own fields, results and errors scroll into view, and labels are readable in dark mode.
- The English panel is English throughout; only text quoted from your document and font names stay Chinese.
- More ways of writing phone numbers, ID numbers and card numbers are masked before anything is shown to the model.

## 0.1.9 (2026-12-21)

- Recommendations: the panel offers other Yunfan tools at the same three moments as every Yunfan plugin: right after a task finishes, after a result has been on screen for a few seconds, and in the account panel's "More tools" list. One card at a time, dismissable with one click, never while you are typing or while a problem needs your attention.
- The card's slot now docks to the bottom of the window so a counted recommendation was really on screen.

## 0.1.8 (2026-12-21)

- VS Code: the card payment page opens beside the panel instead of over it, so paying no longer hides the panel (with two or more editor groups open it takes a tab as before).
- Narrow panels: the refund confirmation and error messages are no longer cut off.

## 0.1.7 (2026-12-20)

- Buying by card (outside mainland China): the card form starts loading as soon as the Pro window or the account panel appears, comes back into the panel by itself when it was slow to load, and is drawn dark in a dark panel.
- VS Code: the card payment page opens in the editor's own browser tab (VS Code 1.109 or later) instead of sending you to the system browser.
- An account that already has Pro is no longer handed an unpaid order.

## 0.1.6 (2026-12-19)

- DeepSeek Harness: the npm package now names its source repository, which the in-app plugin market needs to list it.
- DeepSeek Harness: copying from the panel works, and the welcome strip no longer covers other plugins' strips or the chat box.
- Buying: the buy button and price stay in view in a narrow panel, and you can pay by card inside the panel.
- A notice appears when a newer version is available.

## 0.1.5 (2026-12-17)

- Fixed: in VS Code, links in the panel (the website, buying, other tools) did nothing. They now open in your browser after VS Code asks once.

## 0.1.4 (2026-12-17)

- Fixed: the RedMast panel did not open in newer DeepSeek Harness versions (0.3.0 and its previews).
- Inside Claude, RedMast no longer sends any usage counts.

## 0.1.3 (2026-12-17)

- Update public repository and issue tracker links to `https://github.com/gifts1912`.

- Free for your first 5 documents, without sign-in. Everything done on the same document within two hours is one use; the built-in example never counts.
- Buying shows the WeChat Pay code at once, also inside Claude and Antigravity. Pro unlocks on payment; linking an email comes afterwards.
- Fixed: `redmast install cursor` installs into Cursor only, the same as `--hosts cursor`; an unknown host name is an error (exit code 2) instead of installing everywhere. The same goes for `uninstall`.
- Fixed: `redmast serve <folder>` uses that folder, and extra arguments are reported instead of ignored.

## 0.1.1 (2026-12-14)

- Pricing: RedMast Pro is now a subscription. ¥3.9 / month through WeChat Pay in mainland China, $19.9 / year by card elsewhere, renewed automatically until cancelled. New subscribers get a 7-day free trial after signing in and confirming the subscription; the first charge comes 7 days later. The no-account trial on this computer is gone, and so is the one-time purchase. Earlier one-time purchases remain valid forever.

- Migrate Official MCP Registry namespace to `com.zhiyuanv/redmast` and mirror public repo on GitLab.

## 0.1.0

- First public release. Official document format and gongwen check: turn a Markdown or Word draft into the GB/T 9704 layout with masthead, document number, imprint and page numbers, or check an existing .docx clause by clause. Files are parsed locally.
