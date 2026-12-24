# iPages AI plugins

Official iPages integrations for AI tools. [iPages](https://ipages.ai) hosts static websites: private by default, shared with people and groups. Your AI tool can publish a site, show you the preview, share it, and check who can open it.

Hosted MCP server: `https://api.ipages.ai/mcp` (OAuth sign-in to iPages). The iPages CLI also runs it locally with `ipages mcp`. 20 tools: publish, preview, share, branding, versions and rollback. Docs: [Quickstart](https://ipages.ai/docs/quickstart), [MCP](https://ipages.ai/docs/mcp), [CLI reference](https://ipages.ai/docs/cli-reference).

| Tool | Setup |
|---|---|
| Claude Code | `/plugin marketplace add aprola/ipages-ai-plugins` then `/plugin install ipages@ipages` (MCP server, `ipages` skill, `/ipages:publish`, `/ipages:share`) |
| Claude (claude.ai) | Settings, Connectors, Add custom connector, URL above |
| Cursor | [Add to Cursor](cursor://anysphere.cursor-deeplink/mcp/install?name=ipages&config=eyJ1cmwiOiJodHRwczovL2FwaS5pcGFnZXMuYWkvbWNwIn0%3D) (one click), or [cursor/](cursor/) |
| VS Code | [Install in VS Code](vscode:mcp/install?%7B%22name%22%3A%22ipages%22%2C%22type%22%3A%22http%22%2C%22url%22%3A%22https%3A%2F%2Fapi.ipages.ai%2Fmcp%22%7D) (one click), or [vscode/](vscode/) |
| ChatGPT | [Download the plugin zip](https://github.com/aprola/ipages-ai-plugins/releases/latest/download/ipages-chatgpt-plugin.zip). In ChatGPT: Plugins, Add, drop the zip. Or Add custom MCP server and use the URL above. Details: [chatgpt/](chatgpt/) |
| MCP Registry | `server.json`, name `ai.ipages/ipages` |

Directory submission copy and checklists: [listing/listing.md](listing/listing.md). Logos: [assets/](assets/).

## Layout

`.claude-plugin/` (plugin.json, marketplace.json), `.mcp.json`, `skills/ipages/SKILL.md`, `commands/`, `server.json`, `cursor/`, `vscode/`, `chatgpt/`, `chatgpt-plugin/` (source of the ChatGPT zip), `scripts/build-plugins.sh` (builds `dist/` zips), `listing/` (copy, `tools.json`, `submissions/`), `assets/`, `.github/` (CI).

## Publishing to the MCP Registry (maintainers)

Tag `v*` (it must match `version` in `server.json`); the `release` workflow waits for a reviewer to approve the `release` environment, then logs in with DNS auth (the TXT record on `ipages.ai` holds the public key; the private key is a secret of that environment only) and runs `mcp-publisher publish`. Check: https://registry.modelcontextprotocol.io/v0/servers?search=ipages

## License

MIT. Security: see [SECURITY.md](SECURITY.md).
