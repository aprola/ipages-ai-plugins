# Submission: cursor.directory

Public. Cursor's one-click install link works today: [Add to Cursor](cursor://anysphere.cursor-deeplink/mcp/install?name=ipages&config=eyJ1cmwiOiJodHRwczovL2FwaS5pcGFnZXMuYWkvbWNwIn0%3D). The directory takes a GitHub login or a PR, depending on its current form; check its submit page.

## Fields

- **Name:** iPages
- **One-line:** Publish static sites from your AI tool, private by default, shared with people and groups.
- **Description:** iPages hosts static websites that are private by default. Your AI tool can analyze a folder, deploy it as a preview, show what a deploy would change, go live when you say so, share the site with named people, an email domain or groups, brand its sign-in page, pin and roll back versions, and check who can open it. Nothing is public until you decide.
- **Server URL:** `https://api.ipages.ai/mcp` (streamable HTTP, OAuth 2.1 discovery at `https://api.ipages.ai/.well-known/oauth-protected-resource`)
- **Website / docs:** https://ipages.ai , https://ipages.ai/docs/mcp
- **Repo:** https://github.com/aprola/ipages-ai-plugins (MIT)
- **Logo:** `assets/logo-512.png` (512 px PNG), `assets/logo-256.png`, `assets/logo.svg`; colour `#ff7940`, transparent background
- **Privacy:** https://ipages.ai/legal/privacy
- **Terms:** https://ipages.ai/legal/terms
- **Support:** support@ipages.ai
- **Tools:** 20, with annotations: see `../listing.md` and `../tools.json`
- **Example prompts:** "Turn this report into a web page and share it with the design team." / "Who can open my site `q3-review`?" / "Roll `launch-page` back to the previous deploy."

## Test account plan

The owner creates a reviewer account (`reviewer@ipages.ai` or similar) with a sign-in that has no 2FA the reviewer cannot pass, plus a second address for sharing. Seed one site (for example `review-demo`). Deploys default to previews, so a review cannot change a live site. Script: `list_sites`, `analyze_site`, `plan_deploy`, `deploy` (preview, `create=true`), `share_site` to the second address, `get_access`, `get_branding`, `list_deploys`, `pin_deploy`. Reset the account after review. Credentials go only in the form's private reviewer field, never in this repo.

## Steps

1. Open https://cursor.directory and its submit page for MCP servers.
2. Provide the name, description, repo and the install link above (or the `cursor/mcp.json` content: `{"mcpServers":{"ipages":{"url":"https://api.ipages.ai/mcp"}}}`).
3. If it is a GitHub PR flow, fork its repo, add the entry in its format, open the PR.
Left for the owner: the GitHub or site sign-in.
