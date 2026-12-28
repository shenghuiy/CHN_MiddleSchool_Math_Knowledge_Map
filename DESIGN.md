# 课件视觉规范

- 浅色模式：**Tide Lamp**，来源 https://stringers.io/styles/cards/tide-lamp.md
- 深色模式：**Ember Ribbon**，来源 https://stringers.io/styles/cards/ember-ribbon.md

两份原文都为手机界面而写。用在 Wolfram 笔记本里时：

- 颜色只在 `Theme.wl` 中定义，每个颜色有浅、深两个值，由 `LightDark` 切换；`MathGraph.wl` 和样式表都从那里取色。
- 笔记本链接到样式文件 `LessonStyle.nb`。它由 `Theme.wl` 的 `UpdateLessonStyle[]` 生成，不要直接改它。
- 中文一律用霞鹜文楷（LXGW WenKai），代替原文的 SF Pro / PingFang。
- 笔记本背景只能是单色，所以浅色模式用 Tide Lamp 渐变的中间色 `#D3F0F2`，不做上下渐变。
- Ember Ribbon 的丝带只用作标题和节标题下的分隔线；大幅丝带、顶部光晕和琥珀按钮在笔记本里没有对应的位置，不做。
- 例外：图谱要区分 12 章，所以节点用多种颜色。界面本身（文字、边框、背景）仍守各自规范的限制。
- Tide Lamp 自带的深色配色不使用。

---

# 浅色：Tide Lamp

```yaml
version: alpha
name: Tide Lamp
description: "A gentle, family-friendly iOS style: an aqua-to-foam vertical gradient canvas, deep-teal rounded type, cream cards drawn with a 1.2pt sea-glass outline instead of shadow, a chunky pill progress bar beside a white circular back button, and one butter-yellow slab button that carries the single warm note. Illustration is flat Canvas scenery — layered sine waves, a striped lighthouse, a paper boat."
colors:
  primary: "#1E8FA8"
  accent: "#F4DC7A"
  light:
    canvas-top: "#B2E4EB"
    canvas-mid: "#D3F0F2"
    canvas-bottom: "#F6FCFB"
    surface: "#FBFBF0"
    surface-warm: "#F8F7DF"
    well: "#D3F0F2"
    outline: "#7CC5D2"
    track: "#9AD3DC"
    ink: "#0A5B70"
    text: "#14748B"
    secondary: "#4F8C9A"
    primary: "#1E8FA8"
    primary-deep: "#14748B"
    butter: "#F4DC7A"
    butter-deep: "#E7C64A"
    on-primary: "#FFFFFF"
  dark:
    canvas-top: "#0B3A47"
    canvas-mid: "#0A2F3A"
    canvas-bottom: "#08252E"
    surface: "#103F4C"
    surface-warm: "#16454F"
    well: "#14505F"
    outline: "#2E7F90"
    track: "#1F6474"
    ink: "#E6F7F8"
    text: "#BFE6EA"
    secondary: "#7FB6C0"
    primary: "#3FB3CB"
    primary-deep: "#2B9DB4"
    butter: "#F4DC7A"
    butter-deep: "#E7C64A"
    on-primary: "#06313B"
typography:
  display: { fontFamily: SF Pro Rounded, fontSize: 32px, fontWeight: 700, lineHeight: 1.12, letterSpacing: -0.6px }
  title: { fontFamily: SF Pro Rounded, fontSize: 28px, fontWeight: 700, lineHeight: 1.15, letterSpacing: -0.5px }
  figure: { fontFamily: SF Pro Rounded, fontSize: 46px, fontWeight: 700, lineHeight: 1.0, letterSpacing: -1px }
  card-title: { fontFamily: SF Pro Rounded, fontSize: 25px, fontWeight: 700, lineHeight: 1.15, letterSpacing: -0.4px }
  section: { fontFamily: SF Pro Rounded, fontSize: 19px, fontWeight: 700, lineHeight: 1.2 }
  row-title: { fontFamily: SF Pro Rounded, fontSize: 16px, fontWeight: 600, lineHeight: 1.25 }
  body: { fontFamily: SF Pro Rounded, fontSize: 15px, fontWeight: 500, lineHeight: 1.4 }
  button: { fontFamily: SF Pro Rounded, fontSize: 17px, fontWeight: 700, lineHeight: 1.0 }
  meta: { fontFamily: SF Pro Rounded, fontSize: 13px, fontWeight: 500, lineHeight: 1.3 }
  tab: { fontFamily: SF Pro Rounded, fontSize: 11px, fontWeight: 500, lineHeight: 1.0 }
rounded:
  button: 10px
  card: 14px
  hero: 20px
  tab-bar: 20px
  icon-tile: 10px
  pill: 9999px
spacing:
  margin: 20px
  card-padding: 16px
  row-height: 60px
  row-gap: 10px
  section-gap: 22px
  button-height: 56px
  progress-height: 20px
  back-button: 34px
```

# Design System: Tide Lamp (iOS)

All dimensions are iOS points (front matter writes `px`; 1px = 1pt). Reference device: iPhone 17 Pro, 402pt wide.

## 1. Visual Theme & Atmosphere

Tide Lamp is a bedtime quiet-time companion for families, and it looks like shallow water at dusk. Every screen sits on the same **vertical gradient**: sea-glass aqua `#B2E4EB` at the status bar, thinning through `#D3F0F2` to an almost-white foam `#F6FCFB` at the home indicator. Nothing is ever placed on flat white.

Objects are **cream, outlined, and shadowless**. Cards, rows, chips and inputs are filled with `#FBFBF0` and drawn with a 1.2pt `#7CC5D2` outline — the outline, not elevation, separates them from the water. Type is a single rounded geometric sans in **deep teal ink** `#0A5B70`; there is no black or grey anywhere in the system.

Two saturated blocks do the talking. **Teal** `#1E8FA8` is the brand solid — progress fill, selected rows, the streak tile, the featured card. **Butter** `#F4DC7A` is the one warm note, reserved for the primary slab button and tiny "tonight" markers.

**Key Characteristics:**
- Aqua → foam vertical gradient canvas on every screen; no flat backgrounds
- Cream `#FBFBF0` surfaces with a 1.2pt `#7CC5D2` outline and zero shadow
- Monochrome teal typography: ink `#0A5B70`, text `#14748B`, secondary `#4F8C9A`
- Chunky top chrome: 34pt white back circle + 20pt-tall pill progress bar
- Slab buttons: 56pt tall, only 10pt radius, butter fill with ink label
- Selected state inverts: teal fill, white text, butter number badge

## 2. Color Palette & Roles

### Ink
- **Ink** `#0A5B70`: every headline, row title, button label on butter, numerals.
- **Text** `#14748B`: descriptive paragraphs, eyebrow dates, "2 of 4 done".
- **Secondary** `#4F8C9A`: row details, axis labels, unselected tab labels, footnotes.

### Surfaces
- **Canvas gradient** `#B2E4EB → #D3F0F2 → #F6FCFB`, top to bottom.
- **Surface** `#FBFBF0`: cards, rows, chips, tab bar.
- **Well** `#D3F0F2`: icon tiles, ring and bar tracks.
- **Outline** `#7CC5D2` (1.2pt): all cream objects; dashed (3/3) for upcoming days.
- **Track** `#9AD3DC`: unfilled progress, inactive page dots, quote marks at 55%.

### Accent discipline
- **Teal** `#1E8FA8` fills progress, done checks, bars, selected rows and at most one hero block per screen.
- **Butter** `#F4DC7A` appears as: the primary button, today's bar, the streak pill, one tag on a hero. Never as text colour on cream, never as a card fill.

Contrast: Ink on Surface 7.4:1; Ink on Butter 5.6:1; white on Teal 3.8:1 (used at 16pt semibold and above only).

## 3. Typography & Hierarchy

| Role | Font | Size | Weight | Tracking | Use |
|---|---|---|---|---|---|
| Display | SF Pro Rounded | 32pt | 700 | −0.6 | Cover statement, centred, 2 lines |
| Title | SF Pro Rounded | 28pt | 700 | −0.5 | Screen title, left aligned |
| Figure | SF Pro Rounded | 46pt | 700 | −1.0 | Streak numeral on teal |
| Section | SF Pro Rounded | 19pt | 700 | 0 | Group headings |
| Row Title | SF Pro Rounded | 16pt | 600 | 0 | Session and step rows |
| Body | SF Pro Rounded | 15–16pt | 500 | 0 | Descriptions, line spacing +3 |
| Button | SF Pro Rounded | 17pt | 700 | 0 | Slab buttons |
| Meta | SF Pro Rounded | 13–14pt | 500–600 | 0 | Details, eyebrows, chips |

Principles: one family, weight does the hierarchy. Medium (500) is the lightest weight — regular looks thin on the gradient. Sentence case everywhere; no all-caps. Numerals in data use `.monospacedDigit()`.

## 4. Component & Surface Craft

- **Progress chrome**: 34pt white circle with a 13pt bold teal chevron; 10pt gap; a 20pt-tall capsule track (`#9AD3DC` 75%) with a teal capsule fill, minimum 20pt wide.
- **Slab button**: full width, 56pt tall, 10pt continuous radius, butter fill, ink 17pt bold label, optional 14pt leading glyph. Deliberately squarer than the cards.
- **Session row**: 60pt tall cream card, 14pt radius, 12pt padding. 38pt well tile (10pt radius) with a 15pt teal glyph; title + detail; trailing 24pt teal check disc or an outline-coloured chevron.
- **Step row (selected)**: same shape, 58pt tall, teal fill, white text, butter 30pt number disc, speaker glyph trailing.
- **Featured card**: 204pt tall, 20pt radius, teal fill with night scenery on the right half; butter capsule tag, white 25pt title, white 40pt secondary button.
- **Tab bar**: floating cream bar, 20pt radius, outline, 6pt inner padding, the only soft shadow in the system (`ink 10% / r16 / y8`). The selected tab is a teal 14pt-radius tile with white glyph and label.

## 5. Layout, Spacing & Rhythm

- Screen margin 20pt; card padding 16pt; rows 60pt with 10pt gaps.
- Title block starts 8pt under the safe area; chips 16pt below; hero block 18pt below; sections 22pt apart with 12pt between heading and content.
- Primary buttons are always bottom-anchored, 6pt above the safe area; screens with a tab bar never also show a slab button.
- One teal hero block per screen; everything else stays cream.

## 6. Data, Media & Interactive States

- **Bars**: 26pt wide, 8pt radius, teal; today's bar is butter with a butter-deep outline; upcoming days are 22pt dashed outline stubs. Values sit above bars in 12pt bold ink on a surface-coloured patch, so the guide never strikes through a figure. A dashed outline-coloured guide marks the 10-minute nightly goal.
- **Ring**: 64pt, 10pt stroke, round cap, teal on a well track; count (`4/7`) centred in 18pt bold; caption beside it stays within two lines.
- **Illustration**: Canvas only — 3–4 sine-wave bands from `#8FD3DD` down to `#14748B`, cream lighthouse with two teal stripes and an ink roof, butter lamp and linear-gradient beams, butter sun with three white halo rings. Clouds keep clear of header controls; the crescent moon sits below the beam with its bite punched out (never a colour patch); cover quote marks float outside the text block and never touch a glyph.
- **Done**: teal check disc. **Selected**: teal inversion. **Disabled**: 45% opacity, same colours. **Pressed**: scale 0.98, no colour change.

## 7. Do's & Don'ts

**Do**
- Keep the gradient running behind everything, including the tab bar.
- Separate objects with the 1.2pt outline; let cream sit directly on aqua.
- Use butter once per screen as the thing to tap or the thing that is "today".

**Don't**
- Don't introduce black, grey, or a second accent hue — the palette is teal plus butter.
- Don't add drop shadows to cards or rows; only the floating tab bar has one.
- Don't round the slab button into a capsule; its 10pt corners are part of the character.
- Don't use weights below medium, serif faces, or all-caps eyebrows.

---

# 深色：Ember Ribbon

```yaml
version: alpha
name: Ember Ribbon
description: "A warm-black listening stage lit by one signature: layered molten sound ribbons running violet → magenta → coral → orange → gold, each with a white hairline crest. The ribbons appear large once per screen and thin everywhere else, as dividers, progress and meters. Rounded heavy type, amber primary actions, flat geometric cover art and cocoa surfaces keep the rest disciplined."
colors:
  primary: "#FFC56B"
  accent: "#FF7A1A"
  dark:
    canvas: "#0C0807"
    surface: "#1B1311"
    surface-hi: "#2A1C18"
    hairline: "#FFFFFF14"
    glass: "#FFFFFF1F"
    text: "#FFF3EA"
    secondary: "#B39A8E"
    gold: "#FFC56B"
    orange: "#FF7A1A"
    coral: "#FF4D5E"
    magenta: "#E0348F"
    violet: "#7A3BFF"
    strand-track: "#FFFFFF1C"
typography:
  figure: { fontFamily: SF Pro Rounded, fontSize: 56px, fontWeight: 800, lineHeight: 1.0, letterSpacing: -1.6px }
  display: { fontFamily: SF Pro Rounded, fontSize: 38px, fontWeight: 800, lineHeight: 1.08, letterSpacing: -0.8px }
  title: { fontFamily: SF Pro Rounded, fontSize: 26px, fontWeight: 800, lineHeight: 1.1, letterSpacing: -0.5px }
  section: { fontFamily: SF Pro Rounded, fontSize: 21px, fontWeight: 800, lineHeight: 1.15 }
  button: { fontFamily: SF Pro Rounded, fontSize: 16px, fontWeight: 700, lineHeight: 1.0 }
  row-title: { fontFamily: SF Pro Rounded, fontSize: 15.5px, fontWeight: 700, lineHeight: 1.2 }
  chip: { fontFamily: SF Pro Rounded, fontSize: 13.5px, fontWeight: 700, lineHeight: 1.0 }
  meta: { fontFamily: SF Pro Rounded, fontSize: 12.5px, fontWeight: 500, lineHeight: 1.3 }
  eyebrow: { fontFamily: SF Pro Rounded, fontSize: 11px, fontWeight: 700, lineHeight: 1.0, letterSpacing: 1.4px }
  tab: { fontFamily: SF Pro Rounded, fontSize: 10.5px, fontWeight: 600, lineHeight: 1.0 }
rounded:
  art-row: 14px
  tile: 18px
  mini-player: 20px
  stat-tile: 22px
  card: 30px
  hero: 34px
  pill: 9999px
spacing:
  margin: 16px
  hero-padding: 18px
  tile-gap: 8px
  row-gap: 12px
  section-top: 24px
  section-bottom: 12px
  chip-height: 36px
  button-height: 46px
  strand-height: 12px
  bottom-inset: 170px
```

# Design System: Ember Ribbon (iOS)

All dimensions are iOS points (front matter writes `px`; 1px = 1pt). Reference device: iPhone 17 Pro, 402pt wide. Dark mode only. Every name, cover and number is fictional; all artwork is drawn procedurally.

## 1. Visual Theme & Atmosphere

Ember Ribbon is a dim room with one thing glowing in it. The canvas is a **warm black** (`#0C0807`), never neutral grey or pure `#000`, with one faint radial glow from the top edge (22%, 420pt radius). On that stage sits the signature: **molten sound ribbons**. Six or seven sine bands that swell and thin along their length are stacked and coloured violet → magenta → coral → orange → gold. Each has a 1pt white crest, and the field is drawn twice: blurred 26–34pt for heat, then crisp on top.

The ribbon has two scales and a strict budget. The **field** appears once per screen: the hero card on Home, the week chart on Stats, the full-bleed stage on Now Playing. The **strand** (three bands in 12–26pt) is the system's only decorative line: it divides sections, shows progress and measures share. Nothing else is gradient-filled except the amber primary button.

**Key Characteristics:**
- Warm-black canvas `#0C0807` with one 22% radial glow from the top edge
- Ribbon field: 6–7 bands, violet → gold, 1pt white crest, blurred twin beneath, canvas scrim under type
- Amber primary action (gold `#FFC56B` → orange `#FF7A1A`), orange glow, warm-black label
- Gold is the "live" colour: selected chip and tab, playing title, device name, deltas
- Floating bottom stack: coral-washed mini player above a glass tab capsule, on a solid canvas floor

## 2. Color Palette & Roles

### Stage & surfaces
- **Canvas** `#0C0807`: the only background; also the label colour on amber and gold fills.
- **Surface** `#1B1311`: cards, tiles, inactive chips, circular icon buttons.
- **Surface Hi** `#2A1C18`: mini player base, under a coral 42% → violet 14% wash.
- **Hairline** white 6–10%, 1pt: heroes 10%, capsules 8%, tiles 6%.
- **Glass** white 12% with a 14% stroke, or `ultraThinMaterial`: controls sitting on ribbons.

### Text
- **Text** `#FFF3EA`: headlines, row titles, glyphs. On ribbons, body copy drops to 72–74%.
- **Secondary** `#B39A8E`: metadata, "See all", unselected tabs, timestamps.

### Ember spectrum & accent discipline
- **Violet** `#7A3BFF` → **Magenta** `#E0348F` → **Coral** `#FF4D5E` → **Orange** `#FF7A1A` → **Gold** `#FFC56B`, always in this order. Violet and magenta must be present in every ribbon; they separate this from ordinary warm-dark themes.
- **Gold** means state: selected, playing, live device, positive delta, chart peak.
- **Orange** means energy: waveform glyph, notification dot, saved-offline glyph, button glow.
- **Coral** means affection: the liked heart and the mini-player wash.

## 3. Typography & Hierarchy

| Role | Font | Size | Weight | Tracking | Use |
|---|---|---|---|---|---|
| Figure | SF Pro Rounded | 56pt | 800 | −1.6 | The one big stat numeral; unit 18pt 700 |
| Display | SF Pro Rounded | 38pt | 800 | −0.8 | Hero title on the ribbon field |
| Title | SF Pro Rounded | 26pt | 800 | −0.5 | Screen title, playing track |
| Section | SF Pro Rounded | 21pt | 800 | 0 | Section heads |
| Button | SF Pro Rounded | 16pt | 700 | 0 | Amber pill label |
| Row Title | SF Pro Rounded | 15.5pt | 700 | 0 | Library rows, tiles, mini player |
| Meta | SF Pro Rounded | 12–13.5pt | 500–600 | 0 | Subtitles, counts, timestamps |
| Eyebrow | SF Pro Rounded | 10.5–11pt | 700 | +1.4 | All-caps labels |

Principles: one rounded family; 800 for anything named, 500–600 for anything described. All-caps only in eyebrows. Times and percentages use `.monospacedDigit()`.

## 4. Component & Surface Craft

- **Ribbon field**: `Canvas`, 72 samples per band. Each band is a sine centre line with a slower sine modulating its thickness. Two-stop gradient fill, 1pt 28%-white crest, blurred copy beneath, canvas scrim (0 → 62 → 97%) over the lower two thirds.
- **Ribbon strand**: three bands on the mid-line, amplitude 24% of height, one wave per ~130pt, colour left to right. The mono version (11% white) is the track.
- **Hero card**: 336pt tall, 34pt radius, 18pt padding. Glass eyebrow and 34pt glass ellipsis on top; display title, meta line and action row (46pt amber pill, two 46pt glass icons, overlapped 26pt listener dots) at the bottom.
- **Amber pill / play disc**: gold → orange diagonal, warm-black glyph, shadow `orange 55% / r16 / y6`; a 76pt disc on Now Playing.
- **Library row**: 54pt art (14pt radius; artists are circles), title, meta prefixed by a gold pin or orange saved glyph, trailing ellipsis. No separators; 12pt of air divides rows.
- **Ribbon section header**: title, a 12pt strand fading out to the right, then the sort or "See all" label.
- **Mini player**: 20pt radius, coral → violet wash, gold subtitle naming the output device, 2.5pt gold progress line.
- **Tab capsule**: `ultraThinMaterial` capsule, four tabs, selected in gold. The bottom stack sits on a solid canvas floor with a 26pt fade so content never shows through.

## 5. Layout, Spacing & Rhythm

- Screen margin 16pt (20pt on Now Playing); content starts 6pt below the safe area.
- Header → 14–16pt → chips → 16pt → hero. Sections: 24pt above the title, 12pt below.
- Now Playing stacks from the bottom up: up-next sheet, device row, transport, strand scrubber, title block, lyric pair. The ribbon stage owns the top 560pt, behind the status bar.

## 6. Data, Media & Interactive States

- **Week chart**: sits in the bottom 150pt of a 296pt, 34pt-radius stat card, so the peak label clears the delta line and the next section header never half-peeks above the mini player. Seven cosine-smoothed daily values drawn as three stacked crests (100%, 68%, 38%) in violet → magenta, magenta → orange and orange → gold. The peak day gets a 9pt gold dot ringed in canvas, a dashed stem, a bold label and a gold weekday letter.
- **Strand progress**: coloured strand masked to the progress width over the mono track. The 26pt scrubber adds a 14pt cream knob with an orange glow; 14pt meters have none.
- **States**: selected = gold; playing = gold title + orange waveform; liked = coral heart in glass; active toggle = gold glyph with a 4pt dot; inactive = Secondary. Pressed scales to 0.97. Deltas are gold with an up-right arrow; there is no red or green.

## 7. Do's & Don'ts

**Do**
- Keep violet and magenta in every ribbon.
- Draw every field twice (blurred, then crisp) and keep type on the canvas scrim.
- Use the strand wherever a line, bar or track is needed.
- Let gold mean "live or selected" and nothing else.

**Don't**
- Don't place more than one ribbon field on a screen, or tint card backgrounds with ribbon gradients.
- Don't use neutral greys or pure black; every dark has red-brown in it.
- Don't introduce green, red or blue for status.
- Don't use system `List`, grouped forms, navigation bars or row separators.
