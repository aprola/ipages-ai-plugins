---
name: ipages
description: Publish and share static websites with ipages. Use when the user wants to put a site, prototype, report or docs online, get a preview link, share a page with specific people or groups, brand its sign-in page, roll back a deploy, or keep documents private but reachable by a team.
---

# ipages

ipages hosts static sites. Every site is private by default: only its owner can open it until you share it. The ipages MCP server (`https://api.ipages.ai/mcp`) is bundled with this plugin; the user signs in once through their browser. Docs: [Quickstart](https://ipages.ai/docs/quickstart), [MCP](https://ipages.ai/docs/mcp), [CLI](https://ipages.ai/docs/cli-reference).

## When to use it

- "Put this online", "give me a link", "publish this", "send a preview to my team".
- Private docs, design reviews, reports or prototypes that only some people should see.
- Not for servers, databases or anything that needs a backend: ipages serves static files only.

## Tools (20)

- **Read only:** `list_sites`, `site_status`, `list_deploys`, `get_access`, `get_branding`, `read_page`, `list_files`, `analyze_site`, `plan_deploy`, `list_mounts`.
- **Change state:** `deploy` (preview by default), `pin_deploy`, `share_site`, `set_branding`, `add_mount`.
- **Ask the user first** (marked destructive): `deploy` with `prod=true`, `rollback`, `prune_deploys`, `set_access`, `unshare_site`, `remove_mount`.

## Flow

1. **Build.** Produce a static folder (a build output such as `dist`, `build` or `out`, or plain HTML with an `index.html`). Deploy that folder only, never the whole repository. Keep `.env` and secret files out.
2. **Analyze.** Before a first deploy or a big change run `analyze_site` (CLI: `ipages analyze <folder> --site <name>`). It reports facts, never blocks: secrets that would go out, the biggest files, duplicates, junk, source maps, broken links, a missing home page or 404. Fix the `warn` items that carry a `fix`; ask before anything else; go through its checklist with the user.
3. **Pick a name.** 4 to 40 lowercase letters, digits and dashes; it becomes `<name>.ipages.io`. Tell the user the name before using it. Use `list_sites` to avoid reusing a site by accident.
4. **Plan, then deploy.** Call `plan_deploy` to see what would change, then `deploy` with `create=true` for a new site. A deploy is a **preview** with its own address and does not touch the live site. Use `prod=true` only when the user asks for the live site.
5. **Share.** The site starts private. Ask who should see it, then `share_site` with emails or an `@domain` (viewer only). Roles: `viewer` (default), `deployer` (also deploys and rolls back), `developer` (also domains, deploy keys, site setup, branding), `owner` (full control, including sharing). Ask before giving a role above viewer. Someone new to ipages must accept first: their result says `pending`.
6. **Check access.** Call `get_access` and tell the user in one line who can open the site.
7. **Give the link** the deploy returned.

## Branding the sign-in page

A private site shows a sign-in page to visitors. `get_branding` shows how it looks; `set_branding` changes it (send only what changes; needs the Developer role or above): `name`, `color` (`#rrggbb`), `message`, `show` (`icon` or `logo`), `layout` (`classic`, `split`, `full`), and images (`icon`, `logo`, `cover`, up to 5 `pictures` with the cover).

The same can live in `ipages.json` next to the site, so every deploy applies it:

```json
{ "site": "my-site", "dir": "dist", "access": "private",
  "branding": { "name": "Acme docs", "color": "#0a7a5c", "show": "logo",
    "logo": "img/logo.svg", "signIn": { "layout": "split", "message": "Ask the docs team for access." } } }
```

Image limits: icon 64 KB; logo (png, svg, webp) 512 KB; cover and pictures (png, jpeg, webp) 512 KB.

## Versions: pins and rollback

- `list_deploys` shows deploys newest first, the live one and the pinned ones. A `pruned` deploy cannot be rolled back to.
- `rollback` makes an earlier deploy live at once. Ask first.
- `pin_deploy` keeps a deploy past the site's keep-the-last-N limit (`pinned: false` lets it age out again). The plan caps how many can be pinned.
- `prune_deploys` removes every deploy except the live one, the pinned ones and the newest `keep`. It cannot be undone and is owner only: ask first.

## Rules

- Ask before: `prod=true`, `rollback`, `prune_deploys`, `set_access` to `public` or `signed_in`, `unshare_site`, `remove_mount`, and any role above viewer. Never make a site public unless the user says so.
- To look at a private page (to check what you deployed, or read a page the user shared), use `read_page` (and `list_files` to find it) rather than fetching the URL: a plain fetch is refused on private sites.
- `add_mount` serves a site under a path of a shell site: build the mounted app with that base path first (Vite `base: "/app1/"`, Next `basePath`).
- Deploys send files inline, at most 10 MB in all; larger sites need the CLI.
- Never print or store a site key or token.

## Without MCP

If the tools are missing, use the CLI: `curl -fsSL https://ipages.ai/install.sh | sh`, then `ipages login`, `ipages analyze <folder>`, `ipages deploy <folder> --site <name> --create`, `ipages share <name> ana@example.com`, `ipages deploys pin <id>`. Reference: https://ipages.ai/docs/cli-reference and https://ipages.ai/llms.txt
