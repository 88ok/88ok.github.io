---
title: "What is new in Oink v1.9.1: timeline, duo view, version spaces and media controls"
description: "This site has moved from Oink v1.4.0 to v1.9.1. The page itself is a working sample of the v1.7/v1.8/v1.9 timeline, changelog heading, social quote, audio and video cards, six visual presets, reading width, shortcuts, bilingual duo view and version spaces."
date: 2026-12-05
tags: ["Oink", "Hugo", "Site engineering", "Feature sample"]
weight: 0
---

This site has moved from Oink v1.4.0 to v1.9.1. Every component below is rendered by the theme itself, with no extra plugin or front-end script. The earlier code-driven diagrams are covered by the PlantUML primer in the Chinese edition.

## Timeline: the releases behind this upgrade {#timeline}

v1.4.0
: Browser-side PlantUML rendering: diagrams live in Git beside the source.

v1.6.0
: Plain CSS stylesheets; Sass, Bootstrap JS and Lunr retired; local search replaced by a BM25 engine that handles unspaced Chinese.

v1.7.0
: Six content primitives (timeline, update, video, audio, social, map); shortcuts reorganized; typeset copy added.

v1.8.0
: GitHub and News presets; one shared media control bar; Paper back to its classic warm canvas and blue links.

v1.9.0
: Multiple manual versions and audience spaces in one build; B for translation duo view, V for version comparison; preferred-language translation hints, a local QR share control and unified SEO indexing state.

v1.9.1
: Fixes long footnotes and parent links; notices move above the navbar and Landing cards become clickable across their surface. Translation hints and version banners now default to off — this site explicitly keeps the former enabled.
{.timeline}

A timeline is a definition list plus a `{.timeline}` attribute line. The theme only adds the axis and marker column; print and Markdown output stay readable.

## Changelog headings {#changelog}

## v1.8.0 — Reading styles and media controls {#v18} {.update date="2026-11-28" tags="Added, Changed"}

The heading stays an ordinary level-two heading; the `<time>` element and tag chips come from the trailing attributes. An explicit `{#v18}` anchor lets the bilingual reader sync precisely to this section.

## v1.7.0 — Content primitives and shortcuts {#v17} {.update date="2026-11-28" tags="Added"}

Only the attribute block changes per entry; no new template is needed.

## Social quote {#social}

> [!SOCIAL] Oink `@pgsty`
>
> v1.8.0 adds GitHub and News presets, one three-color progress bar for audio and video, and brings Paper back to its v1.6.0 blue.
{date="2026-11-28" url="https://x.com/pgsty/status/1" platform="x"}

Since v1.8.0 a quoted post is a `> [!SOCIAL]` blockquote with a trailing attribute line. The legacy social shortcode fails to build on the new version and must be migrated. The card is built entirely from page content; the browser makes no request to the platform.

## Media cards {#media}

![Flower clip, CC0](https://interactive-examples.mdn.mozilla.net/media/cc0-videos/flower.mp4)
{caption="v1.8.0 uses one three-color progress bar for playback, volume and captions; without JavaScript the browser's native player remains."}

![T-Rex roar, CC0](https://interactive-examples.mdn.mozilla.net/media/cc0-audio/t-rex-roar.mp3)
{caption="Audio uses the same controls; the first six players preload metadata only, and just one audible player runs at a time."}

The authoring form is an ordinary Markdown image: `![title](media-url)`. URLs ending in `.mp4` / `.mp3` become players through the render hook; Bilibili, YouTube and Vimeo links become cards that load the embedded player only after a click.

## Six presets and bilingual reading {#reading}

The default is still paper, but the appearance menu now offers `paper`, `slate`, `github`, `ink`, `news` and `terminal`. Switching only changes the reader's local choice; it does not alter the site default. Both the footer dock and the navbar trigger work.

Chinese and English articles are authored in pairs here, so `params.ui.compare: true` is enabled. Open the page actions and choose the duo view, or press `B`, to read both versions side by side with scroll sync driven by explicit heading anchors. On narrow screens the panes are shown one at a time. Since v1.9.0, `V` compares versions; this site has a single version, so there is no target.

## Shortcuts and reading width {#shortcuts}

| Key | Action |
| --- | --- |
| `B` | Open duo view |
| `'` | Shortcut sheet |
| `Z` | Zen mode |
| `H` | Local browsing history |
| `T` | Cycle visual preset |
| `Y` | Toggle color mode |
| `X` | Cycle language |
| `L` | Blog index layout |
| `G` | Language home |
| `C` | Cycle spaces (opens commands on a single-space site) |
| `V` | Version duo view / cycle versions (no target on this site) |
| `\` | Open the command palette directly |
| `-` / `=` | Narrow / widen the reading column |

Note that v1.7.0 reorganized the keys: Zen mode moved from `H` to `Z`, and `H` now opens browsing history; language cycling moved from `L`/`Y` to `X`. v1.9.0 added `C` for spaces and `V` for version comparison.

Copying article prose now emits clean rich text suitable for editors such as WeChat, without the page canvas, anchors or line numbers. Plain-text copy is unchanged. A page can opt out with `rich_copy: false`.

## Version spaces and local sharing {#versions}

v1.9.0 lets one Hugo build publish several manual versions and audience spaces; navigation, search and exported documents follow the reader's current edition. This site configures neither, so those entries stay silent and the existing navigation is unchanged.

Structured data now emits a single JSON-LD `@graph` in `<head>` instead of microdata. Canonical, hreflang, x-default and archived-page indexing rules are computed by the theme. The build still strips the `88ok.github.io` domain so every deployment host keeps its own canonical URL.

The share bar gained `qr`: add it to `params.share` to generate a QR code locally without contacting a third-party service. This site still uses the external QR link in the page actions; switching to the local code only requires changing that configuration.

## What the site adapted {#adaptation}

- Site styles moved from `assets/scss/_styles_project.scss` to `assets/css/project.css` as plain CSS; the Sass deprecation warning is gone.
- Page-action and command-palette overrides were rebased on v1.8.0: the cache key uses `compare/page-key.html`, while the site's copy/share/print menu is preserved.
- CI moved to Go 1.27.4 and Hugo 0.171.0 standard edition, with builds going through `scripts/build.sh` for domain stripping and zero-warning checks.
- The local search index moved from `summary` back to `content`; the BM25 engine splits the body into a second file once the index exceeds 2 MiB.
- For v1.9.0 the action templates were rebased with version/role cache keys and the footer dock was updated. The old SEO override was removed: canonical, hreflang and x-default now come from the theme and are stripped of the build domain afterwards.
- For v1.9.1 the `role-index` and footer targets cache keys were aligned with the new signatures; because translation hints now default off, the site sets `language_suggest: true` explicitly to keep its bilingual suggestion.

> Build result after the upgrade: zero WARN, and a fully root-relative output that can be deployed to github.io, Cloudflare Pages or a custom domain as-is.
