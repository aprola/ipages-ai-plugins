# Submission: Claude connectors directory

Do not submit from here: the owner submits through Anthropic's current connector directory form. Requirements to check on the form: public HTTPS server, OAuth working from claude.ai with a fresh account, tool annotations on every tool (done), privacy and terms links, reviewer access.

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

1. Confirm the OAuth callback URLs for claude.ai and Claude Code are allowed in the OAuth client.
2. Create the reviewer account (above) and verify the script from a fresh claude.ai account.
3. Open the current Anthropic connector submission form, paste the fields above, attach the logo, put reviewer credentials in the private field.
4. Submit (owner only).
