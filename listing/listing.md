# iPages directory listing

Single source for every directory submission. Items marked **CONFIRM** need the owner.

## Identity

| Field | Value |
|---|---|
| Name | iPages |
| One-line | Publish static sites from your AI tool, private by default, shared with people and groups. |
| Long | iPages hosts static websites that are private by default. Your AI tool can deploy a folder as a preview, show what a deploy would change, go live when you say so, share the site with named people, a whole email domain or groups, check who can open it, and roll back. Nothing is public until you decide. |
| Categories | Developer tools, Hosting / Deployment, Productivity |
| Website | https://ipages.ai |
| Server URL | https://api.ipages.ai/mcp (streamable HTTP) |
| Local server | `ipages mcp` (stdio), install: `curl -fsSL https://ipages.ai/install.sh \| sh` |
| Repo | https://github.com/aprola/ipages-ai-plugins |
| License | MIT |
| Logo | `assets/logo.svg`, `assets/logo-512.png`, `assets/logo-256.png` (colour `#ff7940`, transparent background) |
| Privacy | https://ipages.ai/legal/privacy |
| Terms | https://ipages.ai/legal/terms |
| Support | support@ipages.ai |
| Docs | https://ipages.ai/docs/mcp (also [Quickstart](https://ipages.ai/docs/quickstart), [CLI](https://ipages.ai/docs/cli-reference)) |

## Authentication

OAuth sign-in to iPages through aprola (browser flow, user consents once). Acts as the signed-in user in their personal space. Local `ipages mcp` uses `ipages login`, or a per-site key (`IPAGES_TOKEN`) that can only deploy and roll back one site.

## Tools

20 tools. Names and annotations are in [tools.json](tools.json), generated from the code (`IPMCP_DUMP=<file> go test ./pkg/ipmcp -run TestDumpTools`), never by hand; every tool sets readOnlyHint, destructiveHint and openWorldHint explicitly. Annotations: RO read-only; D destructive; I idempotent; OW open world (reaches outside iPages). Source: `ipages_go/pkg/ipmcp/tools.go`.

| Tool | Annotations | What it does |
|---|---|---|
| `list_sites` | RO | Sites the caller can see: name, address, live deploy, who can open each. |
| `site_status` | RO | One site: address, live deploy, who can open it, whether it is served. |
| `list_deploys` | RO | A site's deploys, newest first; the live one and pinned ones marked. |
| `get_access` | RO | Who can open a site and who it is shared with, with roles. |
| `get_branding` | RO | How a site looks on its sign-in page: name, colour, icon or logo, layout, pictures, message. |
| `read_page` | RO | Read a page or file of the live deploy, public or private, as the caller (text, html or raw). Files over 2 MB refused. |
| `list_files` | RO | Files of the live deploy with sizes, optionally under a prefix. |
| `analyze_site` | RO | Facts before a deploy: secrets, biggest files, duplicates, junk, source maps, broken links, missing home page; plus a checklist. |
| `plan_deploy` | RO | Dry run of a deploy: files added, changed, removed, bytes, live or preview, quota. Changes nothing. |
| `list_mounts` | RO | Sites served under paths of a shell site. |
| `deploy` | D, OW | Upload files as a new deploy. Preview by default; `prod=true` replaces the live site. At most 10 MB inline. |
| `rollback` | D, I, OW | Make an earlier deploy live at once. |
| `prune_deploys` | D, I | Remove every deploy except the live one, the pinned ones and the newest N. Owner only; not restorable. |
| `set_access` | D, I, OW | Set a site public, signed_in or private. |
| `unshare_site` | D, I | Remove people or a domain from a site. |
| `remove_mount` | D, I | Stop serving a site under a path of a shell. |
| `pin_deploy` | D, I | Keep a deploy past the keep-the-last-N limit, or let it age out. |
| `share_site` | D, I, OW | Share with emails or an @domain as viewer, deployer, developer or owner; notifies by mail. |
| `set_branding` | D, I | Change the sign-in page look; send only what changes. Developer role or above. |
| `add_mount` | I | Serve a site under a path of a shell site. |

## Test account notes (reviewer)

- **CONFIRM:** create a dedicated reviewer account, e.g. `reviewer@ipages.ai`, with a ready sign-in path (no 2FA the reviewer cannot pass) and a seeded site such as `review-demo` shared with a second reviewer address.
- Suggested reviewer script: `list_sites`, `analyze_site`, `plan_deploy` then `deploy` (preview, `create=true`) of a one-file site, `share_site` with the second address, `get_access`, `get_branding`, `list_deploys`, `pin_deploy`.
- Deploys default to previews, so reviewing cannot change a live site. Reset the account after review.
- Put the credentials in each directory's private reviewer field only, never in this repo.

## Checklists

### Anthropic connectors directory
- [ ] Server reachable publicly over HTTPS, OAuth works from claude.ai with a fresh account
- [ ] Tool annotations (readOnlyHint, destructiveHint) set on every tool (done in server; see tools.json)
- [ ] Name, descriptions, logo, privacy, terms, support filled from above
- [ ] Reviewer account and test script supplied (**CONFIRM**)
- [ ] Callback URLs for claude.ai and Claude Code allowed in the OAuth client
- [ ] Submit via the current Anthropic connector directory form

### OpenAI apps directory
- [ ] Developer-mode connector works end to end in ChatGPT
- [ ] Listing copy from `chatgpt/README.md`; logo 512 PNG
- [ ] Organization verified in the OpenAI dashboard
- [ ] Reviewer account supplied (**CONFIRM**)
- [ ] Submit through the apps submission form

### Cursor directory
- [ ] Install link works (`cursor/README.md`)
- [ ] Submit the repo or server on cursor.directory with the logo and description

### VS Code MCP gallery
- [ ] Server listed in the MCP Registry first (the gallery draws from it)
- [ ] Install link works in VS Code stable and Insiders
- [ ] Check the current gallery inclusion rules

### MCP Registry
- [ ] `server.json` valid (`server.json`); namespace verification: see README
- [ ] `mcp-publisher login dns --domain ipages.ai`, then `mcp-publisher publish`
- [ ] Confirm it appears at registry.modelcontextprotocol.io

### Smithery
- [ ] Create the server from the repo or URL on smithery.ai
- [ ] Add the hosted URL; Smithery may need a `smithery.yaml` or scan the server for tools (OAuth servers show as auth-required)
- [ ] Add logo and description from above
