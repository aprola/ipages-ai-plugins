# iPages for VS Code

[Add to VS Code](https://vscode.dev/redirect?url=vscode%3Amcp%2Finstall%3F%257B%2522name%2522%253A%2522ipages%2522%252C%2522type%2522%253A%2522http%2522%252C%2522url%2522%253A%2522https%253A%252F%252Fapi.ipages.ai%252Fmcp%2522%257D)

Or add this to `.vscode/mcp.json`; VS Code spells the key `servers`. The same text is in [mcp.json](mcp.json):

```json
{
  "servers": {
    "ipages": { "type": "http", "url": "https://api.ipages.ai/mcp" }
  }
}
```

Direct link (opens VS Code, no web redirect): `vscode:mcp/install?%7B%22name%22%3A%22ipages%22%2C%22type%22%3A%22http%22%2C%22url%22%3A%22https%3A%2F%2Fapi.ipages.ai%2Fmcp%22%7D`

VS Code asks you to sign in to iPages the first time the server starts.
