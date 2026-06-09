# Install Guide

Note: uploading skills and adding custom connectors on claude.ai requires a paid Claude plan (Pro or higher). The offline planning board (`skill/assets/command-center.html`) works for everyone with no Claude account.

## Claude.ai

1. Run:

```bash
./scripts/package.sh
```

2. Upload the ZIP:

```text
dist/tiktok-slideshow-command-center.zip
```

The ZIP contains a `tiktok-slideshow-command-center/` folder with `SKILL.md` at its root.

3. In Claude, go to:

```text
Customize > Skills > + Create skill > Upload a skill
```

4. Toggle the Skill on.

5. Try:

```text
Use TikTok Slideshow Command Center for my product: [describe product].
```

## Claude Code

Install as a personal skill:

```bash
mkdir -p ~/.claude/skills
cp -R skill ~/.claude/skills/tiktok-slideshow-command-center
```

Then start Claude Code and ask:

```text
Use TikTok Slideshow Command Center to plan 7 TikTok slideshows for my Etsy shop.
```

## Companion UI

Open:

```text
skill/assets/command-center.html
```

The board runs locally in the browser. No build step. No account. No upload.

## Optional Vyral MCP

The Skill does not auto-connect Vyral MCP. Users must explicitly connect it.

Claude Code:

```bash
claude mcp add --transport http vyral https://vyral.farm/api/mcp
```

Claude web or Desktop:

```text
Customize > Connectors > Add custom connector
```

URL:

```text
https://vyral.farm/api/mcp
```

## Test Prompt

```text
Use TikTok Slideshow Command Center for a local coffee shop. Goal: weekend visits. Audience: young professionals who want a low-effort Saturday plan. We have photos of drinks, pastries, the patio, and the menu.
```
