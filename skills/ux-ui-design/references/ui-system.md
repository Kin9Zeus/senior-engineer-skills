# UI system — tokens, type, colour, components

A small, consistent system makes a product look professional and makes the code
cheaper. Decide once; reuse everywhere. Values below are *starting recipes* — pick
your own and record them as tokens.

---

## 1 · Tokens first

Design tokens are named decisions shared by design and code.

```
Primitive  (raw values)     blue-600: #2563EB   space-4: 16px   radius-md: 8px
Semantic   (meaning)        color-action: {blue-600}   color-danger: {red-600}
                            color-text: {gray-900}     color-surface: {white}
Component  (specific)       button-primary-bg: {color-action}
```

Components consume **semantic** tokens, never raw hex. Switching theme (dark mode, a
client's brand) is then a token swap, not a refactor. Store in one file (JSON or CSS
custom properties) and generate platform outputs from it.

## 2 · Colour

- **Neutral scale** 9–11 steps (backgrounds, borders, text); **one brand/action colour**
  with hover/active/subtle variants; **semantic** colours — success, warning, danger,
  info — each with a foreground/background pair.
- **Contrast (WCAG 2.2 AA):** normal text 4.5:1; large text (≥ 24 px, or ≥ 18.66 px bold)
  3:1; UI components and focus indicators 3:1 against adjacent colours. Check pairs with
  a contrast tool — never by eye. Dark mode needs its own checks.
- **Never colour alone** to convey meaning (add icon, text or pattern) — a meaningful share of people (more men than women)
  have some colour-vision difference.
- Brand colours that fail contrast (e.g. a bright yellow on white) are used as
  accents/backgrounds with a dark text pair, not as text colour.
- Limit the palette: one accent, one set of semantic colours. Colour should mean
  something.

## 3 · Typography

- **One or two families** (a UI sans plus optionally a display or mono). System font
  stacks are fast and reliable; webfonts must be self-hosted/subset and use
  `font-display` to avoid blocking text (`performance-engineering`).
- **Scale:** 5–7 sizes on a ratio (e.g. 12, 14, 16, 20, 24, 32, 40 px). Body ≥ 16 px on
  mobile for reading text.
- **Line-height:** ~1.5 body, 1.1–1.3 headings. **Measure:** 45–75 characters.
- **Weights:** two or three. Hierarchy comes from size, weight and spacing, not from
  more colours.
- Use relative units (`rem`) so user font-size preferences and zoom work.
- Numbers in tables: tabular figures, right-aligned.
- Check scripts you must support (accents, non-Latin, right-to-left).

## 4 · Spacing, layout and grid

- Base unit **4 px or 8 px**; every margin/padding is a multiple (4, 8, 12, 16, 24, 32,
  48, 64).
- **Layout grid:** a max content width (~1200 px app, ~680 px reading column), responsive
  columns, consistent gutters. Use CSS grid/flex, container-aware components.
- **Proximity groups meaning** — related items closer together than unrelated ones.
- **Breakpoints** by where the layout breaks (content-driven); typical set: small
  (< 640), medium, large, extra-large. Test at 320 px width and at 400 % zoom (reflow).
- **Alignment** — a few strong left edges beat scattered alignment.

## 5 · Shape, elevation, borders

Three radii (small, medium, full); three elevations (none, raised, overlay); one border
colour and width. Shadows are subtle; elevation communicates layering (menus above
content, modals above all), not decoration.

## 6 · Components — the minimum set

| Component | Requirements |
|---|---|
| **Button** | Variants: primary, secondary, tertiary/ghost, destructive. States: default, hover, focus (visible ring), active, disabled, loading. Labels are verbs. Min target 24 px, aim 44 px on touch |
| **Link** | Distinguishable without colour alone; visited/focus states; descriptive text (not "click here") |
| **Input / textarea** | Visible label, helper text, error text tied via `aria-describedby`, right `type`, `autocomplete`, size to expected input |
| **Select / combobox / date** | Keyboard operable; native where possible; mobile-friendly pickers |
| **Checkbox / radio / switch** | Label is clickable; group legends; indeterminate; switch = immediate effect |
| **Modal / dialog** | Focus trapped and restored; Esc closes; labelled; not for long forms; scroll-lock |
| **Toast / alert** | Role/live region; not the only place an important message lives; dismissible; doesn't vanish too fast |
| **Tooltip / popover** | Triggered by focus as well as hover; no essential info only in a tooltip |
| **Table / list** | Header cells, sorting state announced, empty/loading, responsive plan |
| **Tabs / accordion / menu** | Standard keyboard patterns (arrow keys), `aria-selected`/`expanded` |
| **Navigation** | Current page indicated; skip link; landmarks; mobile menu accessible |
| **Card** | One main action; whole-card click not at the cost of nested controls |
| **Badge / tag / chip** | Never colour only; truncation rule |
| **Avatar / media** | Alt text policy; fixed aspect ratio to avoid layout shift; lazy loading |
| **Empty state / skeleton / spinner** | See `screen-states-and-content.md` |

Build or adopt **accessible primitives** (a headless component library or the platform's
native elements) rather than hand-rolling focus management. Check any library's current
accessibility claims and licence.

## 7 · Icons and imagery

One icon set, one stroke weight/size grid; decorative icons hidden from assistive tech;
meaningful icons labelled. Imagery with a consistent style, compressed and responsive
(`srcset`, modern formats), with alt text policy; avoid text in images. Licences for
every font, icon and photo — keep a record (`T3`).

## 8 · Motion

Motion explains change (where something went, what is new) and gives feedback; it is
not decoration. 100–300 ms for most transitions, ease-out for entrances. Honour
`prefers-reduced-motion` by removing or simplifying movement; no flashing > 3 times per
second; autoplay media off or muted with controls; give pause for moving content.

## 9 · Dark mode and theming

Design with semantic tokens; don't invert colours — re-pick them. Dark surfaces use
slightly lighter elevated layers rather than shadows; reduce large white areas; recheck
contrast and images (logos on dark backgrounds). Respect the OS setting by default and
let users override; persist the choice. Test forms, charts and focus rings in both.

## 10 · Responsive patterns

Navigation collapses to a menu or bottom tabs; tables become cards or scroll with an
affordance; multi-column forms become single column; side panels become pages or sheets;
touch targets grow; hover actions get visible equivalents; avoid horizontal scroll at
320 px. Support portrait and landscape unless the context forbids it.

## 11 · Documentation and governance

- A **living style page** (or Storybook-like catalogue) showing every component in every
  state, with usage notes (do/don't) and accessibility notes.
- Changes via PR to tokens/components; version the system if shared across products.
- Review new components against: does an existing one cover this? is it accessible? is it
  themeable?

## 12 · Quick visual QA checklist

- [ ] Only tokens used; nothing off-scale
- [ ] One clear primary action per screen
- [ ] Contrast verified for text, icons, focus ring, in both themes
- [ ] Focus visible and in logical order; target sizes adequate
- [ ] All states present: empty, loading, error, disabled
- [ ] Text survives 200 % zoom/larger font; layout survives 320 px width
- [ ] Long names, many items, different languages tested
- [ ] Images sized, compressed, with alt text; icons labelled
- [ ] Reduced-motion respected; no autoplay
