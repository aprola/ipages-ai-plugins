---
description: Publish a folder as an iPages preview and give me the link
argument-hint: "[folder] [site-name]"
---

Use the iPages skill to publish `$ARGUMENTS` (if empty: the build output of this project, asking me which folder if unclear). Pick a site name and tell me it, run `plan_deploy`, then `deploy` as a preview with `create=true`. Do not use `prod=true` unless I ask. Finish with the preview link and who can open it (`get_access`).
