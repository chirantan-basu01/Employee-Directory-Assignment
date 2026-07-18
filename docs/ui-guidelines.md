# UI Guidelines

Visual identity: **"staff register"** — ink-navy foundation, one hue per department threaded through every surface, editorial type pairing.

## Color

Defined once in `lib/core/theme/app_theme.dart` (`AppColors`). Never hardcode colors in screens.

- Ink `#14213D` — primary text, display numerals.
- Background `#F7F8FB`, surfaces white with `#E3E6EE` hairline borders (no elevation shadows).
- Department hues (the signature): Engineering `#3E5BBF`, Design `#C94F7C`, Product `#0D9488`, Marketing `#D97B29`, Sales `#4C9A52`, People Ops `#7B5FC0`. Used on avatar rings, filter chips, department cards, and the dashboard donut — always via `AppColors.department(name)`. Palette is validated (lightness band, chroma floor, colorblind separation, 3:1 contrast); revalidate if a hue changes.
- Status: active `#2E8B57`, on leave `#B8860B`.

## Typography

- Display (titles, KPI numerals): Space Grotesk, w600–w700.
- Body: Inter.
- Employee ID tags: IBM Plex Mono via `idTagStyle()` — the register "stamp", never used for anything else.
- Always reference `Theme.of(context).textTheme`; do not create ad-hoc `TextStyle`s for standard text.

## Spacing & layout

- Use `AppSpacing` constants (4/8/16/24/32). No magic paddings.
- Cards: 14 px radius, hairline border, zero margin (grids own the gaps).
- Responsive breakpoint 840 px: bottom `NavigationBar` below, `NavigationRail` above. Content grids use `SliverGridDelegateWithMaxCrossAxisExtent` so column count derives from width, not device checks.

## Loading, error, empty

- Every async screen renders through `AsyncValueView`: shimmer skeleton mirroring the real layout on first load, error card with Retry, previous data kept while recomputing (no flicker while typing a search).
- Empty states name the cause and offer the fix ("No employees match" → "Clear search and filters").

## Accessibility

- Interactive elements ≥ 40 px tap targets; status dots carry `Tooltip`s (never color-only meaning — status is also text on the details screen).
- Shimmer respects `MediaQuery.disableAnimations`.
- Contrast: ink on background ≥ 4.5:1; department hues used for accents, not body text.
