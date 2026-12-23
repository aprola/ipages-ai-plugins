# ipages for Cursor

[Add to Cursor](cursor://anysphere.cursor-deeplink/mcp/install?name=ipages&config=eyJ1cmwiOiJodHRwczovL2FwaS5pcGFnZXMuYWkvbWNwIn0%3D)

Or add this to `.cursor/mcp.json` (project) or `~/.cursor/mcp.json` (all projects); the same text is in [mcp.json](mcp.json):

```json
{
  "mcpServers": {
    "ipages": { "url": "https://api.ipages.ai/mcp" }
  }
}
```

Cursor opens a browser to sign in to ipages the first time. For a local server that uses your `ipages login` instead, install the CLI (`curl -fsSL https://ipages.ai/install.sh | sh`) and use `{ "command": "ipages", "args": ["mcp"] }`.

The link is the base64 of `{"url":"https://api.ipages.ai/mcp"}` in Cursor's install-link format.
