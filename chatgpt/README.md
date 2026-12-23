# ipages for ChatGPT

## Add it as a connector (developer mode)

1. In ChatGPT open Settings, Apps and connectors, Advanced, and turn on **Developer mode**.
2. Choose **Create** (or, at https://chatgpt.com/plugins, press + and **Add custom MCP server**).
3. Name: `ipages`. URL: `https://api.ipages.ai/mcp`. Authentication: OAuth.
4. Create, then sign in to ipages when asked and allow access.
5. In a chat, add the ipages connector from the + menu and ask: "Publish this as a private ipages site and share it with ana@example.com."

Availability depends on your ChatGPT plan; developer mode is beta. Deploys through the connector are previews unless you ask for the live site.

## Listing copy (OpenAI apps directory)

- **Name:** ipages
- **Subtitle (30 chars):** Publish and share web pages
- **Short description:** Publish static sites from chat, keep them private, and share them with the people and groups you choose.
- **Long description:** ipages hosts static websites that are private by default. With this app, ChatGPT can deploy a folder of files as a preview, show what a deploy would change, make it live when you say so, share it with named people or whole domains, check who can open it, and roll back. Nothing is public until you decide.
- **Example prompts:**
  - "Turn this report into a web page and share it with the design team."
  - "Who can open my site `q3-review`?"
  - "Roll `launch-page` back to the previous deploy."
- **Category:** Developer tools / Productivity
- **Auth:** OAuth 2.1 with ipages sign-in (via aprola). Tools and annotations: see [../listing/listing.md](../listing/listing.md).
- **Privacy / Terms / Support:** https://ipages.ai/legal/privacy, https://ipages.ai/legal/terms, support@ipages.ai (to confirm)

The exact field names and limits in the OpenAI submission form change; check them at submission time.
