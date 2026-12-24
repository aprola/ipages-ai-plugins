# Owner to-do for the ChatGPT submission

Only the owner can supply these. Nothing here is a secret: put credentials in the OpenAI form's private reviewer field, never in this repo.

## 1. Finalize the privacy, terms and acceptable-use pages

The live pages show "Draft. Not yet approved." (banner in `ipages_ui/apps/ipages_web/src/pages/legal.tsx`). OpenAI requires a real privacy policy and terms. Sources are in `ipages_ui/apps/ipages_web/legal/` of the `ipages` repo. Replace every placeholder and every `[Lawyer to confirm ...]` or `[Owner to confirm ...]` note, then remove the banner.

`legal/privacy.md`

- `[Company name]`, `[Postal address]` (line 8, and the footer line at 97)
- `[Server hosting provider and region]` (line 61)
- Retention: "[Owner to confirm what is kept and for how long.]" (line 18) and "[Lawyer to confirm retention periods.]" (line 51)
- Transfer wording for the EU and UK (line 70)
- `[Privacy contact]` (lines 81 and 95; until then it points to abuse@ipages.ai)
- Minimum age 16 (line 85) and the 30-day answer time (line 81), both marked for the lawyer
- `[Date]` (line 91, "Last updated")

`legal/terms.md`

- `[Company name]`, `[Postal address]` (lines 12 and 101)
- `[amount]` in the liability cap (line 79), and the cap wording (line 81)
- `[Governing law / country]` (line 89)
- Lawyer notes at lines 18, 50, 64, 72 and 85: minimum age, plan-change notice, stopping the service, warranty, indemnity
- `[Date]` (line 95)

`legal/acceptable-use.md`

- `[Designated copyright agent: name, postal address, email]` (line 45) and the notice and counter-notice wording (56)
- Security reporting safe-harbour wording (64)
- `[Date]` (line 76) and `[Company name]`, `[Postal address]` (line 82)

## 2. Legal entity for the support page

`https://ipages.ai/support` says "iPages is published by [Company name], [Postal address]" (file: `ipages_ui/apps/ipages_web/src/pages/support.tsx`). Give the legal entity name and postal address; use the same values as the legal pages. Also confirm the 3-working-day reply promise, and that support@ipages.ai is read.

## 3. Demo video

`extensions.com.openai.review.demo_recording_url` is deliberately absent from `chatgpt-plugin/plugin.json`. OpenAI requires a reviewer-accessible walkthrough for MCP review. Record one (connect, preview deploy, share, access check, rollback), host it, then add the URL and release a new version. CI accepts the field once it is an https URL.

## 4. Reviewer account and test data

- A reviewer account on ipages.ai: sign-in with no MFA, no email or SMS code, usable from outside any company network, not expiring. Enter it in the OpenAI dashboard's reviewer field.
- A second test address that can receive mail (the review cases use `second-reviewer@example.com`; swap in the real address in `chatgpt-plugin/plugin.json`, in the share case).
- Seed a private site named `review-demo` on that account with **two deploys** (so `list_deploys` and `pin_deploy` have something to show). Reset it after review.

## 5. OpenAI developer and domain verification

- Complete individual or business verification in the OpenAI Platform dashboard for the name "iPages" is published under (needs the `api.apps.write` permission; the project must not be EU data residency).
- Domain verification: OpenAI gives a token; serve it as plain text at `https://ipages.ai/.well-known/openai-apps-challenge` (today it is a 404; add the file under `ipages_ui/apps/ipages_web/public/.well-known/`, the nginx rule serves that folder). Check whether OpenAI also wants it on `api.ipages.ai`.

## 6. OIDC `email_verified` claim

Tested on the lane Keycloak (realm `ipages`, client `ipages-web`) with temporary users, then deleted: the userinfo claims include `email_verified: true` for a verified user and `email_verified: false` for an unverified one. The production realm on ipages.ai was not tested (it needs a real sign-in). To check: sign in once, call `https://ipages.ai/auth/realms/ipages/protocol/openid-connect/userinfo` with the token and confirm `email_verified` is present. The `email` client scope's "email verified" mapper must be on for the clients ChatGPT registers (dynamic client registration). Note the discovery document's `claims_supported` list does not name it; that list is informational.
