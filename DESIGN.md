# 课件视觉规范

- 浅色模式：**Tide Lamp**，来源 https://stringers.io/styles/cards/tide-lamp.md
- 深色模式：**Spearmint Arc**，来源 https://stringers.io/styles/cards/spearmint-arc.md

两份原文都为手机界面而写。用在 Wolfram 笔记本里时：

- 颜色只在 `Theme.wl` 中定义，每个颜色有浅、深两个值，由 `LightDark` 切换；`MathGraph.wl` 和样式表都从那里取色。
- 笔记本链接到样式文件 `LessonStyle.nb`。它由 `Theme.wl` 的 `UpdateLessonStyle[]` 生成，不要直接改它。
- 中文一律用霞鹜文楷（LXGW WenKai），代替原文的 SF Pro / PingFang。
- 笔记本背景只能是单色，所以浅色模式用 Tide Lamp 渐变的中间色 `#D3F0F2`，不做上下渐变。
- Spearmint Arc 的刻度弧拉直后用作标题和节标题下的分隔线，九段，中间一段亮。工程网格、木琴头、渐变按钮和底部导航在笔记本里没有对应的位置，不做。
- 每个标题只有一个词用 `Highlight` 样式，深色时变成薄荷绿。
- 图谱的连线是“琴弦”：平时灰色，正在看的变薄荷绿。

## 色弱

不能只靠颜色传达信息，颜色之外总有第二种区分方式：

| 信息 | 颜色 | 第二种方式 |
|---|---|---|
| 12 章（紧凑图） | 深色：上册灰阶、下册绿阶，按章由暗到亮；浅色：6 种色相 | 节点里的章号；圆是上册，方是下册 |
| 4 个领域（宽图） | 每个领域一种 | 圆、三角、方、菱形 |
| 本课、先修、后续 | 实心薄荷绿、深绿、灰 | 本课带光晕；深色时先修是空心环 |

改深色的章颜色时，同一册内任意两色在红、绿、蓝色弱（Machado 2009）和全灰度下的 OKLab 色差（×100）都要不小于 8，和背景的对比度不小于 3:1。浅色的色相达不到这个标准，靠章号和形状区分。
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

# 深色：Spearmint Arc

```yaml
version: alpha
name: Spearmint Arc
description: "A dark, instrument-bench iOS style: green-black canvas with a faint engineering grid, heavy white grotesque headlines that turn spearmint for exactly one phrase, a segmented cents arc with a fading radial needle as the recurring data motif, one warm Canvas-drawn wooden headstock as the only non-green object, and a left-to-right mint gradient capsule for the single primary action."
colors:
  primary: "#5FD49B"
  accent: "#F4C152"
  dark:
    canvas: "#0E1110"
    surface: "#191D1C"
    raised: "#242928"
    segment: "#363C3A"
    segment-center: "#4A514F"
    hairline: "#2C3230"
    ink: "#FFFFFF"
    text: "#E4E8E6"
    secondary: "#98A19D"
    tertiary: "#5E6663"
    mint: "#5FD49B"
    mint-deep: "#3BA877"
    mint-wash: "#15291F"
    on-mint: "#0B1F15"
    amber: "#F4C152"
    wood-light: "#C9752F"
    wood-dark: "#8E4319"
    cream: "#F2DCB8"
    steel: "#C9CCC6"
typography:
  display: { fontFamily: SF Pro, fontSize: 29px, fontWeight: 700, lineHeight: 1.12, letterSpacing: -0.5px }
  hero-title: { fontFamily: SF Pro, fontSize: 32px, fontWeight: 700, lineHeight: 1.1, letterSpacing: -0.7px }
  figure: { fontFamily: SF Pro, fontSize: 46px, fontWeight: 700, lineHeight: 1.0, letterSpacing: -1px }
  note: { fontFamily: SF Pro, fontSize: 40px, fontWeight: 700, lineHeight: 1.0 }
  section: { fontFamily: SF Pro, fontSize: 20px, fontWeight: 700, lineHeight: 1.2 }
  row-title: { fontFamily: SF Pro, fontSize: 17px, fontWeight: 600, lineHeight: 1.25 }
  cta: { fontFamily: SF Pro, fontSize: 18px, fontWeight: 600, lineHeight: 1.0 }
  body: { fontFamily: SF Pro, fontSize: 15px, fontWeight: 400, lineHeight: 1.35 }
  meta: { fontFamily: SF Pro, fontSize: 14px, fontWeight: 400, lineHeight: 1.3 }
  eyebrow: { fontFamily: SF Pro, fontSize: 11px, fontWeight: 600, lineHeight: 1.0, letterSpacing: 0.7px }
  gauge-label: { fontFamily: SF Pro, fontSize: 11.5px, fontWeight: 500, lineHeight: 1.0 }
  tab-number: { fontFamily: SF Mono, fontSize: 13.5px, fontWeight: 600, lineHeight: 1.0 }
  tab: { fontFamily: SF Pro, fontSize: 11px, fontWeight: 500, lineHeight: 1.0 }
rounded:
  badge: 6px
  outline-pill: 10px
  art: 12px
  tile: 16px
  card-small: 18px
  card: 22px
  hero: 24px
  capsule: 9999px
spacing:
  margin: 18px
  card-padding: 16px
  card-gap: 12px
  section-gap: 30px
  gauge-stroke: 11px
  grid-step: 30px
  cta-height: 58px
  dock-height: 66px
```

# Design System: Spearmint Arc (iOS)

All dimensions are iOS points (front matter writes `px`; 1px = 1pt). Reference device: iPhone 17 Pro, 402pt wide. Sample product: **Stillpitch**, a fictional guitar tuner and tab library.

## 1. Visual Theme & Atmosphere

Spearmint Arc looks like a luthier's bench at night: almost everything is a green-leaning black (`#0E1110`), and the only light in the room is one cool spearmint LED (`#5FD49B`). A faint 30pt engineering grid (white at 3.5%) fades in across the lower two-thirds of every screen.

The signature is the **cents arc**: an 80° sweep cut into nine butt-capped grey segments with tick labels from −20 to +20, a white triangle riding above it, and a 3pt needle that drops radially from the arc and dissolves into nothing. Whichever segment the needle sits in turns mint. The same arc reappears on the stats screen as the weekly average drift — it is the brand's one chart shape.

A Canvas-drawn **wooden headstock** (burnt orange to walnut, cream binding, steel posts) rises from the bottom of the tuner — the only warm object in a cool, flat system. Headlines are heavy white SF Pro with **exactly one phrase recoloured mint**. Selection is never a tint: it is a **black tile with a 1pt mint outline**.

**Key Characteristics:**
- Green-black canvas `#0E1110` with a 30pt hairline grid, masked to fade in from 28% → 62% of screen height
- Segmented cents arc: 9 segments, 11pt stroke, 0.9° gaps, mint on the active segment, radial needle fading mint → clear
- One spearmint accent `#5FD49B`; amber `#F4C152` only for stars and out-of-tolerance values
- Two-line bold headline with a single mint phrase; no nav bars, no large titles
- Primary CTA: 58pt capsule, horizontal gradient `#3BA877 → #62D69D`, soft mint glow
- Selected state: black fill + 1pt mint stroke (tuning card, meta chip, current chord)

## 2. Color Palette & Roles

### Surfaces
- **Canvas** `#0E1110` — the only background; never pure black except inside selected tiles.
- **Surface** `#191D1C` — cards, stat tiles, chart containers.
- **Segment** `#363C3A` / **Segment-center** `#4A514F` — arc segments, inactive bars, staff bar lines.

### Text
- **Ink** `#FFFFFF` — headlines, figures, titles.
- **Text** `#E4E8E6` — values, fret numbers ahead of the playhead.
- **Secondary** `#98A19D` — artists, units, gauge labels, captions.

### Accent discipline
- **Mint** `#5FD49B` — the one highlighted headline phrase, active segment and needle, the active string, played fret numbers, progress, trailing section links, selected outlines.
- **Amber** `#F4C152` — rating stars and drift beyond ±4 cents. Never a button.

Contrast: Ink on Canvas 19.0:1; Mint on Canvas 10.3:1; Secondary on Surface 6.4:1; On-mint on Mint 9.3:1.

## 3. Typography & Hierarchy

| Role | Font | Size | Weight | Tracking | Use |
|---|---|---|---|---|---|
| Display | SF Pro | 29pt | 700 | −0.5 | Two-line screen headline with one mint phrase |
| Hero title | SF Pro | 32pt | 700 | −0.7 | Song title over artwork |
| Figure | SF Pro | 46pt | 700 | −1.0 | `±2.4` drift; unit in 17pt 500 secondary |
| Note | SF Pro | 40pt | 700 | 0 | Detected pitch; octave in 18pt 600 secondary |
| Section | SF Pro | 20pt | 700 | 0 | Section heads, paired with a 14pt mint link |
| Row title | SF Pro | 17pt | 600 | 0 | Song and tuning names |
| CTA | SF Pro | 18pt | 600 | 0 | Gradient capsule label |
| Body / Meta | SF Pro | 15 / 14pt | 400 | 0 | Artists, captions, lyric line (italic) |

Principles: weight does the hierarchy — 700 for what you read first, 400–500 for the rest. The 11pt 600 eyebrow (+0.7 tracking) is the only all-caps role; fret numbers are SF Mono 13.5pt 600. Every number uses `.monospacedDigit()`; cents use the `¢` sign.

## 4. Component & Surface Craft

- **Cents arc**: centre sits one radius below the top inset; radius = (width/2 − 40) / sin 40°, so the ±20 end labels sit fully inside the frame. Segment bounds `−20, −16, −12, −7, −3, +3, +7, +12, +16, +20`. Labels 28pt outside the arc; white triangle 9–20pt outside; needle 3pt, round cap, 128pt long (78pt in the compact card).
- **Headstock**: single Canvas, 372pt tall, bleeding off the bottom edge. Cream 3pt binding, seven faint grain strokes, six steel posts (24pt, bevel gradient), six strings that run post → nut → off-screen, the active string drawn mint.
- **String buttons**: 44pt circles at 40pt from each edge, aligned to post rows. Idle = Raised + grey letter; tuned = Mint-wash + 1.5pt mint ring; active = solid mint, On-mint letter, 9pt halo at 16%.
- **Cards**: Surface fill, 22pt continuous radius, 16pt padding, no border and no shadow. The one "continue" card earns a 1pt mint outline at 55%.
- **Selected tile**: black fill + 1pt mint stroke; label turns mint.
- **CTA capsule**: 58pt, gradient left → right, shadow `mint 22% / r18 / y8`. The floating bar behind it fades to solid canvas within its top 20%, so scrolled content never shows beside the buttons.
- **Hero artwork**: black scrim 0% at 25% height → 60% at 62% → 85% at the bottom, keeping the title legible over the sound-hole disc.
- **Dock**: floating capsule, 66pt, fill `#1D2221`, 1pt white 7% stroke, shadow `black 50% / r22 / y10`; four items, selected in mint, the rest tertiary.

## 5. Layout, Spacing & Rhythm

- Screen margin 18pt; card gap 12pt; section gap 30pt; section head to content 14pt.
- Headline starts 10–14pt below the status bar — there is no navigation bar on any screen.
- Tuner stack, top to bottom: headline → instrument row (24pt) → arc (206pt) → note readout → headstock pinned to the bottom.

## 6. Data, Media & Interactive States

- **Week bars**: 22pt wide, 7pt radius, 132pt plot scaled to 50 min. Days under goal = Segment; goal met = `#2F5B47`; today = mint vertical gradient with its value above. Goal is a dashed 1pt tertiary line.
- **Drift by string**: diverging 6pt capsule around a 2×14pt white centre tick; within ±4¢ mint, beyond it amber, with the string letter and value recoloured to match.
- **Tab staff**: six 1pt lines, bar lines every four beats, numbers knocked out on a Surface-coloured 14pt box. Numbers behind the playhead are mint; ahead are Text. Playhead is a 2pt mint line fading at both ends.

## 7. Do's & Don'ts

**Do**
- Recolour exactly one phrase per headline in mint, and make it the phrase that carries the meaning.
- Reuse the segmented arc for any tolerance or accuracy reading instead of inventing a ring or donut.
- Mark selection with black fill + mint outline.

**Don't**
- Don't introduce a second accent hue, a red error colour, or mint-tinted card backgrounds.
- Don't add shadows to cards — depth comes from the three-step surface ladder.
- Don't use photographs, system `List`/`Form` styling, or a large-title navigation bar.
