# ipages AI plugins

Official ipages integrations for AI tools. [ipages](https://ipages.ai) hosts static websites: private by default, shared with people and groups. Your AI tool can publish a site, show you the preview, share it, and check who can open it.

Hosted MCP server: `https://api.ipages.ai/mcp` (OAuth sign-in to ipages). The ipages CLI also runs it locally with `ipages mcp`.

| Tool | Setup |
|---|---|
| Claude Code | `/plugin marketplace add ipages/ai-plugins` then `/plugin install ipages` (MCP server, `ipages` skill, `/ipages:publish`, `/ipages:share`) |
| Claude (claude.ai) | Settings, Connectors, Add custom connector, URL above |
| Cursor | [cursor/](cursor/) |
| VS Code | [vscode/](vscode/) |
| ChatGPT | [chatgpt/](chatgpt/) |
| MCP Registry | `server.json`, name `ai.ipages/ipages` |

Directory submission copy and checklists: [listing/listing.md](listing/listing.md). Logos: [assets/](assets/).

## Layout

`.claude-plugin/` (plugin.json, marketplace.json), `.mcp.json`, `skills/ipages/SKILL.md`, `commands/`, `server.json`, `cursor/`, `vscode/`, `chatgpt/`, `listing/`, `assets/`.

## Publishing to the MCP Registry (maintainers)

The name `ai.ipages/...` needs proof that we own `ipages.ai`:

1. `openssl genpkey -algorithm Ed25519 -out key.pem` (OpenSSL 3; macOS system LibreSSL will not do).
2. Publish the public key either as a TXT record on `ipages.ai` (`v=MCPv1; k=ed25519; p=<base64 pubkey>`) or at `https://ipages.ai/.well-known/mcp-registry-auth` (200, no redirect, no WAF block).
3. `mcp-publisher login dns --domain ipages.ai --private-key <hex>` (or `login http`), `mcp-publisher validate`, `mcp-publisher publish`.

## License

MIT. Security: see [SECURITY.md](SECURITY.md).
