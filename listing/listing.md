# ipages directory listing

Single source for every directory submission. Items marked **CONFIRM** need the owner.

## Identity

| Field | Value |
|---|---|
| Name | ipages |
| One-line | Publish static sites from your AI tool, private by default, shared with people and groups. |
| Long | ipages hosts static websites that are private by default. Your AI tool can deploy a folder as a preview, show what a deploy would change, go live when you say so, share the site with named people, a whole email domain or groups, check who can open it, and roll back. Nothing is public until you decide. |
| Categories | Developer tools, Hosting / Deployment, Productivity |
| Website | https://ipages.ai |
| Server URL | https://api.ipages.ai/mcp (streamable HTTP) |
| Local server | `ipages mcp` (stdio), install: `curl -fsSL https://ipages.ai/install.sh | sh` |
| Repo | https://github.com/ipages/ai-plugins (not created yet) |
| License | MIT |
| Logo | `assets/logo.svg`, `assets/logo-512.png`, `assets/logo-256.png` (colour `#ff7940`, transparent background) |
| Privacy | https://ipages.ai/legal/privacy |
| Terms | https://ipages.ai/legal/terms |
| Support | support@ipages.ai (**CONFIRM**, placeholder) |
| Docs | https://ipages.ai/docs/mcp |

## Authentication

OAuth sign-in to ipages through aprola (browser flow, user consents once). Acts as the signed-in user in their personal space. Local `ipages mcp` uses `ipages login`, or a per-site key (`IPAGES_TOKEN`) that can only deploy and roll back one site.

## Tools

Read = read-only hint; Write = changes state; Destructive = marked destructive (asks for care). Source: `ipmcp/tools.go`.

| Tool | Label | What it does |
|---|---|---|
| `list_sites` | Read | Sites the caller can see, with address, live deploy and access. |
| `site_status` | Read | One site: address, live deploy, access, whether it is served. |
| `list_deploys` | Read | A site's deploys, newest first. |
| `get_access` | Read | Who can open a site and who it is shared with. |
| `plan_deploy` | Read | Dry run of a deploy; changes nothing. |
| `list_mounts` | Read | Sites served under paths of a shell site. |
| `deploy` | Write, destructive (prod) | Upload files as a preview; `prod=true` replaces the live site. |
| `rollback` | Write, destructive | Make an earlier deploy live. |
| `set_access` | Write, destructive | Set a site public, signed_in or private. |
| `share_site` | Write | Share with emails or an @domain as viewer, deployer or owner; notifies by mail. |
| `unshare_site` | Write, destructive | Remove people or a domain. |
| `add_mount` | Write | Serve a site under a path of a shell site. |
| `remove_mount` | Write, destructive | Stop serving a site under a path. |
| `read_page` | Read | **CONFIRM:** named in the skill, but not in `tools.go` at the time of writing. Add it to the server before submitting, or remove it from `skills/ipages/SKILL.md` and this table. |

## Test account notes (reviewer)

- **CONFIRM:** create a dedicated reviewer account, e.g. `reviewer@ipages.ai`, with a ready sign-in path (no 2FA the reviewer cannot pass) and a seeded site such as `review-demo` shared with a second reviewer address.
- Suggested reviewer script: `list_sites`, `plan_deploy` then `deploy` (preview, `create=true`) of a one-file site, `share_site` with the second address, `get_access`, `rollback`.
- Deploys default to previews, so reviewing cannot change a live site. Reset the account after review.
- Put the credentials in each directory's private reviewer field only, never in this repo.

## Checklists

### Anthropic connectors directory
- [ ] Server reachable publicly over HTTPS, OAuth works from claude.ai with a fresh account
- [ ] Tool annotations (readOnlyHint, destructiveHint) set on every tool (done in server)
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
