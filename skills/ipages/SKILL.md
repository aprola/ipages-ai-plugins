---
name: ipages
description: Publish and share static websites with ipages. Use when the user wants to put a site, prototype, report or docs online, get a preview link, share a page with specific people or groups, or keep documents private but reachable by a team.
---

# ipages

ipages hosts static sites. Every site is private by default: only its owner can open it until you share it. The ipages MCP server (`https://api.ipages.ai/mcp`) is bundled with this plugin; the user signs in once through their browser.

## When to use it

- "Put this online", "give me a link", "publish this", "send a preview to my team".
- Private docs, design reviews, reports or prototypes that only some people should see.
- Not for servers, databases or anything that needs a backend: ipages serves static files only.

## Flow

1. **Build.** Produce a static folder (a build output such as `dist`, `build` or `out`, or plain HTML with an `index.html`). Deploy that folder only, never the whole repository. Keep `.env` and secret files out.
2. **Pick a name.** 4 to 40 lowercase letters, digits and dashes; it becomes `<name>.ipages.io`. Tell the user the name before using it. Use `list_sites` to avoid reusing a site by accident.
3. **Plan, then deploy.** Call `plan_deploy` to see what would change, then `deploy` with `create=true` for a new site. A deploy is a **preview** with its own address and does not touch the live site. Use `prod=true` only when the user asks for the live site.
4. **Share.** The site starts private. Ask who should see it, then `share_site` with emails or an `@domain`, or groups where offered. Roles: `viewer` (default), `deployer`, `owner`. Ask before giving a role above viewer.
5. **Check access.** Call `get_access` and tell the user in one line who can open the site.
6. **Give the link** the deploy returned.

## Rules

- Ask before: `prod=true`, `rollback`, `set_access` to `public` or `signed_in`, `unshare_site`, and `remove_mount`. Never make a site public unless the user says so.
- To look at a private page (to check what you deployed, or read a page the user shared), use `read_page` rather than fetching the URL: a plain fetch is refused on private sites.
- To change an earlier state, `list_deploys` then `rollback` with the deploy id.
- Never print or store a site key or token.

## Without MCP

If the tools are missing, use the CLI: `curl -fsSL https://ipages.ai/install.sh | sh`, then `ipages login`, `ipages deploy <folder> --site <name> --create`, `ipages share <name> ana@example.com`. Reference: https://ipages.ai/llms.txt
