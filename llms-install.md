# Official Document Format & Gongwen · RedMast

Official document format and gongwen check: turn a Markdown or Word draft into the GB/T 9704 layout with masthead, document number, imprint and page numbers, or check an existing .docx clause by clause. Files are parsed locally.

## MCP configuration

```json
{
  "mcpServers": {
    "redmast": {
      "command": "npx",
      "args": ["-y", "gongwen-official-document-format-redmast-mcp@latest", "mcp"]
    }
  }
}
```

Node.js 24 or newer is required. The server runs on this computer and does not upload the files it reads.
