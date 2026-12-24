# Submission: Smithery

Public, no company login: a GitHub sign-in is enough. Smithery can add a hosted (URL) server; because ours needs OAuth, its tool scan shows auth-required.

## Fields

- **Name:** ipages
- **One-line:** Publish static sites from your AI tool, private by default, shared with people and groups.
- **Description:** ipages hosts static websites that are private by default. Your AI tool can analyze a folder, deploy it as a preview, show what a deploy would change, go live when you say so, share the site with named people, an email domain or groups, brand its sign-in page, pin and roll back versions, and check who can open it. Nothing is public until you decide.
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

1. Open https://smithery.ai/new, sign in with GitHub, choose to add a server by URL or from the repo https://github.com/aprola/ipages-ai-plugins.
2. Enter the server URL, name, description and logo above.
3. If it asks for a config schema, none is needed: the server takes no parameters (sign-in is OAuth).
4. Publish, then check the listing page shows the tools or an auth-required note.
Left for the owner: the GitHub sign-in on smithery.ai (a person, not a bot).
