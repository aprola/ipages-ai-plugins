# iPages for ChatGPT

## Install the plugin (zip)

1. Download [ipages-chatgpt-plugin.zip](https://github.com/aprola/ipages-ai-plugins/releases/latest/download/ipages-chatgpt-plugin.zip).
2. In ChatGPT open Plugins, press **Add**, then **New Plugin**, and drop the zip into the box.
3. Sign in to iPages when asked and allow access. The plugin bundles the iPages MCP server and the `ipages` skill.

Or skip the zip: Plugins, **Add**, **Add custom MCP server**, URL `https://api.ipages.ai/mcp`, authentication OAuth (see below).

The zip is built from [../chatgpt-plugin/](../chatgpt-plugin/) by `scripts/build-plugins.sh`.

## Add it as a connector (developer mode)

1. In ChatGPT open Settings, Apps and connectors, Advanced, and turn on **Developer mode**.
2. Choose **Create** (or, at https://chatgpt.com/plugins, press + and **Add custom MCP server**).
3. Name: `ipages`. URL: `https://api.ipages.ai/mcp`. Authentication: OAuth.
4. Create, then sign in to iPages when asked and allow access.
5. In a chat, add the iPages connector from the + menu and ask: "Publish this as a private iPages site and share it with ana@example.com."

Availability depends on your ChatGPT plan; developer mode is beta. Deploys through the connector are previews unless you ask for the live site.

## Listing copy (OpenAI apps directory)

- **Name:** iPages
- **Subtitle (30 chars):** Publish and share web pages
- **Short description:** Publish static sites from chat, keep them private, and share them with the people and groups you choose.
- **Long description:** iPages hosts static websites that are private by default. With this app, ChatGPT can deploy a folder of files as a preview, show what a deploy would change, make it live when you say so, share it with named people or whole domains, check who can open it, and roll back. Nothing is public until you decide.
- **Example prompts:**
  - "Turn this report into a web page and share it with the design team."
  - "Who can open my site `q3-review`?"
  - "Roll `launch-page` back to the previous deploy."
- **Category:** Developer tools / Productivity
- **Auth:** OAuth 2.1 with iPages sign-in (via aprola). Tools and annotations: see [../listing/listing.md](../listing/listing.md).
- **Privacy / Terms / Support:** https://ipages.ai/legal/privacy, https://ipages.ai/legal/terms, support@ipages.ai

The exact field names and limits in the OpenAI submission form change; check them at submission time.
