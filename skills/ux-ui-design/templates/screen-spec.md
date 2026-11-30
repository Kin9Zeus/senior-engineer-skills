# Screen spec — {{screen name}}

> A developer should be able to build this without guessing. Names tokens and
> components, not hex values and pixels.

| | |
|---|---|
| **Route** | `/…` |
| **Purpose** | One sentence: what the user accomplishes here |
| **Who can see it** | roles / ownership rule |
| **Entry points** | from where users arrive |
| **Primary action** | the one dominant action |
| **Linked stories** | IDs |

## Layout

- **Mobile (< sm):** order of regions, what collapses
- **Tablet / desktop:** columns, sticky areas, max width
- **Regions:** header · main · aside · footer — landmarks

## Content and components

| Element | Component | Tokens / variant | Data source | Notes |
|---|---|---|---|---|
| Title | `Heading level 1` | `text-2xl` | static | one `h1` |
| | | | | |

## States

| State | Appearance | Behaviour | Copy |
|---|---|---|---|
| Loading | skeleton of final layout | | |
| Empty (first run) | | | |
| Empty (filtered) | | | |
| Error — validation | | | |
| Error — network/server | | retry | |
| No permission | | | |
| Success | | | |
| Disabled | | reason shown | |
| Extreme data | long names · 10k rows | truncation / paging | |

## Forms (if any)

| Field | Label | Type / `autocomplete` | Required | Validation | Error message |
|---|---|---|---|---|---|

Submit: label · loading behaviour · double-submit prevention · what is kept on error.

## Interaction

Keyboard: tab order · shortcuts · escape/enter behaviour · focus after actions (e.g. return
focus to the trigger when a dialog closes).
Pointer/touch: target sizes · hover equivalents · gestures with alternatives.

## Accessibility

Landmarks and headings · accessible names for icon buttons · live regions for dynamic
messages · error identification · colour independence · contrast checked pairs · reduced
motion behaviour.

## Responsive and performance notes

Breakpoint behaviour · images (sizes, lazy, aspect ratio) · fonts · expected LCP element ·
no layout shift.

## Analytics (with consent where required)

| Event | When | Properties (no personal data) |
|---|---|---|

## Content and localisation

Strings externalised: yes/no · plural rules · date/number formats · RTL notes.

## Acceptance (design QA)

- [ ] Matches spec at all breakpoints; tokens only
- [ ] All states implemented
- [ ] Keyboard and screen-reader pass
- [ ] Copy approved
- [ ] Performance budget met
