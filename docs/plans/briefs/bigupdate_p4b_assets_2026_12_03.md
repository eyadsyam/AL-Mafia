# Phase P4b+: every new picture for the big update (Codex images)

Read `docs/plans/briefs/bigupdate_common_2026_12_03.md` first, including its Skills section. For this phase, read and follow these skills:
- `C:\Users\MO\.claude\skills\codex-gpt-image-2-5-flare\SKILL.md` (the built-in Codex image tool, and alpha checks for transparent assets);
- `prompt-images`;
- `game-art-bible`, `game-asset-production` and `high-end-visual-design`, found under `C:\Users\MO\.agents\skills\` or `C:\Users\MO\.claude\skills\`.

Use only the built-in Codex image generation tool. No paid service, no web images, and no copying of another game's characters or art.

## Where things go
- Everything goes to `build/review/big_update_assets/`. That folder is git-ignored and the owner approves from it.
- Do not write into `assets/`, `lib/` or any tracked file except `docs/PROGRESS.md`.
- Final files: WebP quality 90 for opaque images, PNG with real alpha for transparent ones, at the exact pixel sizes below. Resize and crop with Pillow after generating.
- Keep every prompt you used in `build/review/big_update_assets/PROMPTS.md`.
- Also make one `contact_sheet.jpg` showing everything at small size, labelled.
- A run of P2a is working in this worktree at the same time, on code. Do not touch any file outside `build/review/big_update_assets/` and `docs/PROGRESS.md`.

## The house style (match it exactly)
Look at these before generating, and pass them as reference images:
- `assets/images/card_face_{mafia,silencer,elder,sniper,doctor,detective,citizen}.webp` (900×1350);
- `assets/images/gallery/gallery_*.webp` (768×1152);
- `assets/images/offline/bg_roles_fan.webp`.

The cards are vintage monochrome playing cards:
- aged bone paper and an ornate black inner frame;
- a dramatic black-and-white engraved or painted character in Egyptian and Arab dress;
- a capital Latin letter plus a small symbol in two opposite corners, the bottom one rotated 180°;
- no colour except paper warmth.

Match the frame, paper, grain, lighting and figure scale. The faces are original characters, Egyptian looks.

## 1. Four role cards (900×1350 WebP), plus a gallery portrait each (768×1152 WebP, styled like `gallery_*.webp`)

| File stem | Role | Corner letter, symbol | Character |
|---|---|---|---|
| `card_face_jester` / `gallery_jester` | المهرج, Mafia side | J, a small theatre mask | A lean man in an ornate dark coat with a ruffled jester collar. He holds a smiling theatre mask half over his face, and the visible half is serious. Playful and dangerous. No clown makeup, no colour |
| `card_face_godfather` / `gallery_godfather` | العرّاب, Mafia boss | B, a signet ring | An older man in a 1940s Cairo three-piece suit and tarboosh. He sits in a carved chair with a cigar, smoke curling, and a heavy signet ring. Half his face is in shadow. Calm power |
| `card_face_guard` / `gallery_guard` | الحارس, town | G, a small shield | A tall, broad watchman in a long coat and turban. He holds a lantern in one hand and a staff in the other, the staff arm held out sideways as if shielding someone behind him. A steady face |
| `card_face_undertaker` / `gallery_undertaker` | التُّربي, town | U, a small shovel | An old gravedigger in a worn galabeya and wrapped turban. He leans on a shovel among old Cairo tombs at dusk (the City of the Dead), with a lantern at his feet. Quiet, knowing eyes |

No text on the cards apart from the corner letters. The Arabic names are drawn by the app, not in the image.

## 2. «السهرة» (the nightly online event)
1. `sahra_mode_shadows.webp`, `sahra_mode_brutal.webp`, `sahra_mode_all_roles.webp`, `sahra_mode_open_whisper.webp`, each 1080×720.
   - These are atmospheric backgrounds for the «طريقة الليلة» card. Each must stay readable under a dark scrim with text on top.
   - Shadows: an alley at night with long shadows. Brutal: a table with knocked-over chairs and a single hanging bulb. All roles: the seven existing cards plus four face-down cards fanned on a table. Open whisper: two figures whispering, with a sliver of light between them.
   - Monochrome with a faint warm lamp glow at most. No text.
2. `stamp_shadows.png`, `stamp_brutal.png`, `stamp_all_roles.png`, `stamp_open_whisper.png`, each 512×512 with transparency.
   - These are round wax-seal or ink-stamp emblems, each with its mode's motif, all in one consistent set. Bone and ink tones. No letters.
3. `frame_sahra.png`, 1024×1024 with transparency.
   - This is the profile-avatar frame earned with all four stamps: an ornate round frame that carries the four stamp motifs around it.
   - The centre must be fully transparent (an avatar shows through), with about a 70% diameter opening.
4. `sahra_emblem.png`, 256×256 with transparency: a small crescent-and-lantern night emblem for the Home line.

## 3. Rooms and the end of a match
1. `host_crown.png`, 256×256 with transparency: a small engraved crown in bone and ink, for the host's seat.
2. `end_card_bg.webp`, 1080×1350: the background of the shareable end-of-match card. A dark felt table edge with scattered face-down cards and room at the centre for text. No text.
3. `league_emblem.png`, 512×512 with transparency: the «دوري الشلة» emblem, a laurel-framed card suit or cup in the same engraved style. No letters.

## Checks
- Each transparent PNG has real alpha: transparent corners and no painted checkerboard. Show the alpha check output.
- Every file has the exact size listed. Print a table of file, size and mode.
- The contact sheet exists.
- Your report names the skills you used and lists any asset you think is weak, with a reason.

Do not commit. Claude reviews, and the owner approves before anything moves to `assets/`.
