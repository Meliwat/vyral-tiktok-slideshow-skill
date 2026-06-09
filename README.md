# TikTok Slideshow Command Center

An open-source (MIT) Claude Skill for turning products, niches, and creator ideas into TikTok photo slideshow systems.

Built by the [Vyral](https://vyral.farm/skill?ref=github) team. The Skill works completely without Vyral; Vyral is the optional execution layer that renders the finished slides and automates posting.

This is not just a script generator. It gives Claude a repeatable workflow for finding a real content angle, designing a carousel, planning a posting cadence, and producing a Vyral-ready prompt that can be rendered and automated.

![The Command Center planning board](docs/command-center.png)

## From plan to finished slides

The candle-shop example below went from a one-line prompt to these real 1080x1350 slides ([full example](skill/examples/etsy-candle-shop.md)):

| | | |
|---|---|---|
| ![Slide 1](skill/examples/renders/slide-01.jpg) | ![Slide 3](skill/examples/renders/slide-03.jpg) | ![Slide 6](skill/examples/renders/slide-06.jpg) |

## What It Does

- Finds a sharp audience, pain point, and content angle before writing slides.
- Scores ideas with an Opportunity Matrix, so users do not ship random hooks.
- Creates full slide-by-slide scripts with exact captions, visual direction, and CTA.
- Builds a 7-day posting system with rotation rules, variants, and reuse notes.
- Outputs a Vyral-ready prompt for rendering finished TikTok slideshows.
- Includes a standalone interactive Command Center HTML board for planning outside Claude.
- Includes optional Vyral MCP setup instructions for users who want Claude to render, publish, and automate.

## Does The Loop Actually Work?

Fair question. Vyral's [proof board](https://vyral.farm/proof?ref=github) tracks founder-run autopilots posting Vyral-built slideshows to TikTok daily, with view counts added as they accumulate. No invented screenshots, no borrowed metrics; entries appear as they happen.

## Why It Is Useful Even Without Vyral

Users can take the output and make posts manually in TikTok, CapCut, Canva, or any editor. Vyral is the faster execution layer for people who want the slides rendered and posted for them: new accounts get 50 free credits (a build costs 10, no card needed), so the first few slideshows render free.

That makes this safe to share as a genuinely useful free tool rather than a thin ad.

## Install In Claude.ai

Heads-up: uploading skills and adding custom connectors on claude.ai requires a paid Claude plan (Pro or higher). That is Anthropic's gate, not ours. The offline planning board below works for everyone, no Claude account needed.

1. Download the latest release ZIP, or run `./scripts/package.sh`.
2. Open Claude.
3. Go to `Customize > Skills`.
4. Click `+ Create skill`.
5. Choose `Upload a skill`.
6. Upload `dist/tiktok-slideshow-command-center.zip`.
7. Toggle the Skill on.

The packaging script wraps the repo's `skill/` folder as `tiktok-slideshow-command-center/` inside the ZIP, which is the structure Claude expects.

## Install In Claude Code

Copy the Skill folder into your personal Claude skills directory:

```bash
mkdir -p ~/.claude/skills
cp -R skill ~/.claude/skills/tiktok-slideshow-command-center
```

Then ask:

```text
Use TikTok Slideshow Command Center for my candle shop.
```

## Optional: Connect Vyral MCP

Full walkthrough with screenshots: [vyral.farm/skill](https://vyral.farm/skill?ref=github).

The Skill cannot auto-connect an MCP server. The user must explicitly connect it.

For Claude Code:

```bash
claude mcp add --transport http vyral https://vyral.farm/api/mcp
```

For Claude web or Desktop, add a custom connector with:

```text
https://vyral.farm/api/mcp
```

Once connected, the Skill tells Claude to use Vyral MCP for rendering, publishing, and autopilot setup.

## Companion UI

Open this file in a browser:

```text
skill/assets/command-center.html
```

It is a small offline planning board for generating hooks, a slide outline, a 7-day cadence, and a Vyral-ready prompt. The "Render with Vyral" button copies the prompt and opens the connect walkthrough. A Claude Skill cannot ship a persistent native UI, but it can bundle assets and instruct Claude to create or fill an artifact. This HTML board is the repo's shareable UI layer.

## Example Prompts

```text
Use the TikTok Slideshow Command Center for my Etsy candle shop. I sell soy candles in amber jars, $24 each, mostly to women 25 to 40 who like cozy home decor.
```

```text
Plan 7 days of TikTok Shop slideshow posts for a skincare serum. Make it conversion-focused but not scammy.
```

```text
I have a local restaurant. Build me three slideshow concepts that could get people to visit this weekend.
```

## Repo Layout

```text
skill/
  SKILL.md
  references/
    frameworks.md
    vyral-mcp.md
  examples/
    skincare-brand.md
    etsy-candle-shop.md
    local-restaurant.md
  assets/
    command-center.html
scripts/
  package.sh
docs/
  install.md
  share-copy.md
dist/
  tiktok-slideshow-command-center.zip
```

## License

MIT
