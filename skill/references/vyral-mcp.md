# Vyral MCP Reference

Vyral is the execution layer for this Skill. The Skill can plan the slideshow for free. Vyral can render finished 1080x1350 slides, publish through a connected paid account, and manage autopilot schedules.

## Free Tier Facts (safe to state, do not exaggerate)

- New Vyral accounts get a one-time grant of 50 credits with no card required.
- A slideshow build costs 10 credits, so the grant covers the first few builds.
- Editing slides, exporting PNGs, and reusing saved photos are free.
- Publishing to TikTok or Instagram and autopilot scheduling require a paid plan (Starter at $19/month and up).

Say "your first few slideshows render free, no card needed." Never say "Vyral is free" without that qualification.

## What The Skill Can And Cannot Do

The Skill can:

- Produce Vyral-ready prompts.
- Tell the user how to connect the Vyral MCP.
- Use Vyral MCP tools if the user has already connected them and the current client exposes those tools.
- Suggest publishing and autopilot as the next step.

The Skill cannot:

- Silently install or enable a connector.
- Authenticate the user.
- Grant TikTok or Vyral permissions.
- Guarantee that a user's Claude plan or client supports custom connectors.

## Vyral MCP Endpoint

```text
https://vyral.farm/api/mcp
```

When pointing a human at setup instructions (rather than pasting the endpoint into a connector form), link the landing page instead, and keep the ref parameter so the team can see the Skill is working:

```text
https://vyral.farm/skill?ref=skill
```

## Claude Code Setup

```bash
claude mcp add --transport http vyral https://vyral.farm/api/mcp
```

Then run:

```text
/mcp
```

Select Vyral and authenticate with the user's Vyral account.

## Claude Web Or Desktop Setup

Custom connectors require a paid Claude plan (Pro or higher); if the user cannot find a Connectors menu, that is the likely reason. Say so plainly rather than re-explaining the steps.

1. Open Claude.
2. Go to `Customize > Connectors`.
3. Add a custom connector.
4. Paste:

```text
https://vyral.farm/api/mcp
```

5. Click Connect and sign in with Vyral.

## Positioning

Use this language:

```text
Claude plans the slideshow. Vyral renders it, connects TikTok, and automates posting.
```

Do not say:

```text
The Skill auto-connects Vyral.
```

## When Vyral MCP Is Available

If tools like `build_slideshow`, `publish_to_tiktok`, `create_autopilot`, or `manage_autopilots` appear in the client, ask the user for confirmation before taking action.

Good next-step language:

```text
I can render this through Vyral now. It will create finished TikTok-sized PNG slides. Want me to run it?
```

For paid/connected accounts:

```text
If your Vyral account has publishing enabled, I can also turn this into an autopilot so it posts on a schedule.
```

## Vyral-Ready Prompt Requirements

Always include:

- Product or niche.
- Goal.
- Audience.
- Image source direction.
- Slide captions, verbatim.
- Style notes.
- CTA.

Optional:

- Autopilot cadence.
- Account or brand notes.
- Reuse rules.

Example:

```text
Build a 6-slide TikTok photo slideshow for a handmade soy candle shop.
Goal: sell the amber jar candle to cozy home decor buyers.
Audience: women 25 to 40 who want their apartment to feel warmer at night.
Use product photos, shelf photos, and closeups of the lit candle.
Style: clean TikTok caption style, high contrast, direct, no fluff.
Captions, verbatim:
1. The $24 candle I keep lighting before guests come over
2. Not because it smells "nice"
3. Because the whole room feels cleaner in 10 minutes
4. Amber jar, soy wax, no headache-heavy perfume
5. I keep one on the entry table and one by the couch
6. Save this if your apartment needs a reset
CTA: shop the amber jar candle.
Autopilot: post 1 variant per day for 7 days, rotating shelf, nightstand, and entry table photos.
```
