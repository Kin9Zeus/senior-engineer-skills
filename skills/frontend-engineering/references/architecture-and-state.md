# Frontend architecture and state

Framework-agnostic principles with examples. Check current documentation for APIs.

---

## 1 · Rendering strategies

| Strategy | HTML comes from | Good for | Watch out |
|---|---|---|---|
| **Static (SSG)** | Build time | Marketing, docs, blogs; best speed/SEO/cost | Stale until rebuild; use incremental revalidation if content changes |
| **Server rendering (SSR)** | Each request | Personalised-but-indexable pages | Server cost and latency; cache carefully; no secrets in rendered props |
| **Client rendering (CSR/SPA)** | Browser after JS | Logged-in apps | Blank first paint, SEO/GEO invisible, heavy JS |
| **Hybrid / islands / server components** | Mixed per component/route | Content with interactive parts | Boundaries and data-flow rules; more moving parts |
| **Streaming** | Chunks as ready | Slow data under a fast shell | Fallback states must be designed |

Decide **per route** and record why. Test with JavaScript disabled for anything meant to
be discovered. A simple, boring multi-page site beats an SPA for content.

## 2 · Project structure

```
src/
  app/ or routes/        route definitions, layouts (thin)
  features/<name>/
    components/          feature UI
    hooks/               feature logic
    api/                 calls + types for this feature
    index.ts             the ONLY public surface of the feature
  ui/                    design-system components (no business logic)
  lib/                   utilities, api client, formatting, i18n, analytics wrapper
  styles/ or tokens/     design tokens, global styles
  tests/                 shared test utils, E2E specs
```

Rules enforced by lint: `ui` imports nothing from `features`; features import each
other only via `index.ts`; no cyclic imports; no deep relative paths (use aliases).

## 3 · Component design

- **Presentational vs container:** UI components render props; hooks fetch and compute.
- **Composition over configuration:** prefer slots/children to ever-growing boolean props.
- **Controlled vs uncontrolled:** pick one per component and document it.
- **Props:** minimal, typed, with sensible defaults; avoid passing whole objects when two
  fields are needed; no prop drilling beyond ~2 levels (use composition or context).
- **Keys, memoisation, effects:** measure before optimising; effects are for syncing with
  external systems, not for computing derived data (derive during render).
- **Side-effects & cleanup:** every subscription/timer/listener has cleanup; handle
  race conditions (ignore stale responses).

## 4 · State taxonomy (where each lives)

```
Server state  → data-fetching/cache layer (keys, staleTime, retries, invalidation)
URL state     → router search params / path (filters, pagination, tabs, selection)
Form state    → form library or local controlled state
UI state      → local component state
Global client → small store/context: session, theme, flags (keep < 10 items)
Persistent    → storage with try/catch; non-sensitive only
```

**Derived data is not state** — compute it. **Normalise** only if you truly share entities
across many views; otherwise let the cache layer own it.

## 5 · The data layer

```ts
// one typed client; types derived from the schema (OpenAPI/zod), not hand-written twice
const api = createClient({ baseUrl, getToken, timeoutMs: 10_000 });
```

- **Boundary validation:** parse API responses with a schema; fail loudly in development,
  degrade gracefully in production, and report schema mismatches.
- **Error taxonomy:** network / timeout / 401 / 403 / 404 / 409 / 422 (field errors) / 429
  (retry-after) / 5xx. Each maps to a UI behaviour defined in the screen spec.
- **Retries:** automatic only for idempotent GETs, with backoff and jitter; for POST use
  idempotency keys.
- **Auth:** refresh handling in one place; on 401 redirect to sign-in and return to the
  intended page; never loop.
- **Caching:** set staleness per query; invalidate on mutations; prefetch on intent
  (hover/focus) for likely next screens.
- **Real-time:** WebSockets/SSE/polling chosen by need; reconnect with backoff; handle
  duplicates and ordering; stop when the tab is hidden.

## 6 · Routing

- Route table mirrors the IA in the UX brief; **stable, readable URLs**.
- **Guards:** redirect unauthenticated users; but remember the **server enforces
  authorisation** — guards are UX.
- **Code split by route**; prefetch likely next routes.
- **404 and error routes** exist and are designed; trailing-slash and case policy decided;
  redirects for moved URLs (SEO).
- **Focus and announcements** on navigation for accessibility; scroll restoration.
- **Deep links** work from cold start (important for emails and mobile).

## 7 · Forms at scale

Schema-driven (single source for validation and types); field components with consistent
labels/errors; async validation (uniqueness) with debounce; multi-step flows keep state in
the URL or a draft so reload/back doesn't lose work; autosave for long forms; accessible
error summary; server errors mapped to fields; sensitive fields never logged or stored.

## 8 · TypeScript practice

`strict` plus `noUncheckedIndexedAccess`; no `any` without a comment; discriminated unions
for states (`{status:'loading'} | {status:'error', error} | {status:'ok', data}`) so
impossible states are unrepresentable; branded types for IDs; exhaustive `switch` with a
`never` check; derive types from schemas; lint rules for unused/floating promises.

## 9 · Error handling

- Route- and widget-level **error boundaries** with fallback UI and a retry.
- Global listeners for unhandled errors/rejections and chunk-load failures (new deploy
  invalidated old chunks → prompt to refresh).
- Report with **release version, route, user id (pseudonymous), request id**; scrub
  personal data; sample noisy errors.
- User-facing messages from the copy set — never raw server text.

## 10 · Styling approach

Pick one approach (CSS modules, utility classes, CSS-in-JS with zero-runtime, or plain
CSS with custom properties) and use design tokens through it. Keep specificity low; avoid
global overrides; use logical properties; ship critical CSS for public pages; remove unused
CSS. Check that the approach doesn't hurt performance (runtime CSS-in-JS can).

## 11 · Dependencies

Before adding one: does the platform already do it? size (check bundle impact)? maintained?
licence compatible? accessible? security record (`security-hardening/references/supply-chain.md`)?
Prefer small focused libraries; wrap third-party APIs behind your own module so replacement
is cheap. Remove unused dependencies regularly.

## 12 · Decision records worth writing

Rendering strategy per route · state approach · data-fetching library · styling approach ·
component library choice · browser support policy · i18n approach · error-tracking tool ·
testing stack. One page each, using `project-blueprint/templates/adr.md`.
