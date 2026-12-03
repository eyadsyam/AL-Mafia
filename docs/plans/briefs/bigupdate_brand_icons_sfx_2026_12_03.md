# Big update: icons, brand kit and sound effects (Codex, free tools only)

Read `docs/plans/briefs/bigupdate_common_2026_12_03.md` first, including its Skills section. For this run, read and follow these skills:
- `C:\Users\MO\.claude\skills\codex-gpt-image-2-5-flare\SKILL.md`
- `brand-guidelines`
- `higgsfield-brandkit` (for the structure of a brand kit only; do **not** call Higgsfield, it has no credits)
- `game-art-bible`
- `game-asset-production`
- `sound-effects` (ElevenLabs)
- `ffmpeg`
- `arabic-natural-writing`

Find each under `C:\Users\MO\.agents\skills\<name>\` or `C:\Users\MO\.claude\skills\<name>\`.

**Free tools only:** the built-in Codex image tool, local code (Python, Pillow, SVG, ffmpeg), and the owner's ElevenLabs plan within the budget below. No other paid service.

All output goes to `build/review/brand_sfx/` (git-ignored). Do not write to `assets/`, `lib/`, or any tracked file except `docs/PROGRESS.md`. Two other Codex runs share this worktree: P2a (code) and an image run writing to `build/review/big_update_assets/`. Do not touch their files.

## Look first
Before making anything, study these to match their style:
- `assets/icons/role_*.webp` and `badge_frame.webp` (512×512 RGBA)
- `assets/images/card_face_*.webp`
- `assets/images/titles/`
- `assets/images/offline/`
- `design-system/foundations/{colors,typography,spacing-motion}.html`
- `design-system/screens/big-update-2-mockups.html`

The identity is bone (#C2BDB2) on near-black (#0F0F0F), with Cairo and IBM Plex Sans Arabic type, engraved vintage card art, and no bright colours. The app name «سيد المافيا: Mafia Master» never changes.

## 1. Role art: not needed
Every role already has its card face and gallery portrait (`assets/images/card_face_*.webp`, `assets/images/gallery/*`), and the four new roles are being drawn in another run. The app uses those, not small role icons. Make **no** role icons.

## 2. UI icon set (SVG, 24×24 grid, 2 px stroke, round caps, `currentColor`)
One line family, drawn as clean hand-written SVG and checked at 24 px and 48 px:
- `sahra` (crescent with a lantern), `stamp`, `frame`, `crown`, `league` (cup)
- `invite_link`, `share`, `rematch` (two cards in a circular arrow), `friends_online`, `queue`
- `rules` (cards with a slider), `room`, `mic_on`, `mic_off`, `reaction`

Also provide an HTML preview page `icons.html` showing them all in bone on black at both sizes.

## 3. Brand identity kit (`build/review/brand_sfx/brand/`)
- `BRAND-KIT.md`. Its content:
  - logo usage, clear space and minimum sizes;
  - the palette with hex values and roles (from `design-system/foundations/colors.html`; do not invent new colours);
  - type scale (Cairo, IBM Plex Sans Arabic; line-height 1.6, letter-spacing 0);
  - the photo and illustration style (from the card faces);
  - the iconography rules;
  - motion principles (fast, purposeful, no bounce, 150–350 ms UI, honouring reduced motion);
  - the sound principles (no sound while one player holds the phone at night; Doc 05 rule 4);
  - voice and tone in Egyptian Arabic (short, plain, no tips);
  - do's and don'ts.
- **Wordmark lockups**, rendered from the real fonts in `assets/fonts/` with code (SVG or Pillow), never with an image model, because AI-drawn Arabic letters come out wrong:
  - «سيد المافيا» alone;
  - «سيد المافيا» with «Mafia Master» under it;
  - a horizontal lockup with the existing mark, if one exists in `assets/` (grep for the logo or app icon).

  Make each in bone-on-black and in ink-on-bone, as SVG and as a 2048 px PNG.
- **Social templates** (1080×1350 and 1080×1920, PNG plus an editable SVG): a post frame and a story frame in the identity, with empty slots for a screenshot and a headline. No marketing copy.
- **`brand-board.png`**, 2400×1600: one board showing the logo, palette, type, icons, card art and a sample screen.

## 4. Sound effects (ElevenLabs sound generation)
**Budget.**
- Before you start, run `node C:\Users\MO\bin\elevenlabs_quota.mjs` and note the credits left.
- Spend at most **4,000 credits** in total, and stop before going over.
- Print the quota again at the end.

**Key.** It is in `~/.mafia-master/elevenlabs.key`. The file also holds note lines, so take the line that starts with `sk_`. Never print it, log it, or put it in any file or command line that gets echoed. Read it inside the script.

Match the existing sounds in `assets/audio/` before generating. Measure their LUFS and true peak with ffmpeg, and match the new ones to them. The existing sounds are dry, short, analogue, and have no tonal "good" or "bad" colour (see the header of `tool/generate_audio.py`). Generate one or two takes each, pick the best, trim the silence, and fade the tails.

Name the files as below and export each as both `.mp3` and `.ogg`:

| File | Moment | Character, length |
|---|---|---|
| `sahra_open` | the Sahra starts (Home line, push) | soft oud pluck and lantern hum, 1.5 s |
| `stamp_press` | a Sahra stamp is earned | wax seal press, 0.6 s |
| `frame_unlock` | the frame is earned (all 4 stamps) | layered paper and metal flourish, 1.8 s |
| `room_create` | the host makes a room | wooden table knock and chair, 0.8 s |
| `crown_pass` | the host role moves to another seat | a light metallic slide, 0.7 s |
| `seat_fill` | a player takes a seat in the lobby | a card placed on felt, 0.4 s |
| `countdown_tick` | the 20 s public-room countdown | a muted wood tick, 0.15 s |
| `deal_cards` | cards dealt to every seat | a quick card riffle, 1.2 s |
| `reaction_pop` | a reaction floats up | a soft pop, 0.25 s |
| `rematch` | «ماتش تاني» | a shuffle and a tap, 0.9 s |
| `league_rank_up` | a player moves up in «دوري الشلة» | two-note rise, neutral, 0.8 s |
| `coin_gift` | a coin gift lands in the wallet | a few coins on wood, 0.7 s |

None of these may play during a night action on a phone one player is holding. Note in a `SOUNDS.md` where each is meant to play.

## Checks
- An alpha check on every transparent PNG.
- A size table covering every file, with its size and mode.
- SVGs render. Open `icons.html` in a browser, or rasterise the SVGs with a script and confirm each one is non-empty.
- A loudness table for the new sounds next to three existing ones.
- Quota before and after, and the credits spent.
- `contact_sheet.jpg` of all the images.

## Report
- The skills used.
- Anything weak, and why.

Do not commit.
