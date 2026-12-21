# Changelog

## Unreleased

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
