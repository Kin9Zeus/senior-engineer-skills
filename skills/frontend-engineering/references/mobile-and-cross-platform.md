# Mobile, desktop and cross-platform delivery

Store policies, OS versions and framework capabilities change often. **Check the current
platform documentation and store guidelines** before committing to a plan; nothing here
is a statement of current rules.

---

## 1 · Choose the delivery model

| Option | Best when | Trade-offs |
|---|---|---|
| **Responsive web** | Content and tasks that fit a browser; fastest to ship | No store presence; limited device APIs |
| **PWA** | Web app with install, offline, push where the platform allows | Capability differs per platform; check support |
| **Cross-platform framework** (React Native, Flutter, etc.) | One team, shared logic, near-native UI | Native module gaps; upgrade churn |
| **Hybrid wrapper** (web in a native shell) | Existing web app needing a store listing | Performance/UX feels web; store review scrutiny |
| **Fully native** | Heavy device integration, top performance, platform polish | Two codebases and skillsets |

Default for a small team: **responsive web or PWA first**; add a cross-platform app when
device features or distribution truly require it. Record the decision as an ADR with the
reasons and the exit cost.

## 2 · Architecture for apps in users' hands

- **Old versions live forever.** Version your API; support the last N app versions; send
  the app version on every request; plan a **forced-upgrade** mechanism and message for
  breaking changes.
- **Offline-first or offline-tolerant:** local storage with a defined schema and
  migrations; queue writes with idempotency keys; conflict policy (last-write-wins,
  merge, ask the user); visible sync status.
- **Local data security:** secure storage (OS keychain/keystore) for tokens; encrypt
  sensitive local data; clear on logout; consider screenshot/backup exposure.
- **Network:** timeouts, retries with backoff, handling captive portals and flaky links;
  small payloads; pagination; image sizes for the device.
- **Battery and data:** batch background work; avoid polling; respect low-power and
  data-saver modes.

## 3 · Permissions and privacy

Ask **in context** with a pre-explanation; request the minimum; handle "denied" and
"don't ask again" with a path to settings; don't gate core features on optional
permissions. Declare every data type collected and every SDK's collection in the store
privacy disclosures; keep them in sync with the privacy policy; audit third-party SDKs
(analytics, ads, crash) for data flows (`privacy-compliance`). **Account deletion** inside
the app is required by some stores — check the current policy.

## 4 · Push notifications

Use the platform services; store tokens server-side per device; remove invalid tokens;
user-level preferences and quiet hours; no sensitive content in the payload; deep-link
into the right screen; rate-limit; test on real devices and in background/killed states.

## 5 · Deep links and navigation

Universal/App links so URLs from email and the web open the app; handle cold start, signed-
out state and missing content; keep a web fallback page; map them to the route table.

## 6 · Accessibility and platform conventions

Follow each platform's current human-interface guidelines; support dynamic type/font
scaling, screen readers (VoiceOver/TalkBack), reduced motion, high contrast, touch
target sizes, orientation, and keyboard/switch control where relevant. Test with the
real assistive tech on devices.

## 7 · Builds, signing and release

- **Reproducible CI builds**; version/build numbers automated and monotonic.
- **Code signing** keys/certificates stored in a secrets manager, backed up, with a
  documented renewal and revocation process; losing a signing key can strand an app.
- **Channels:** internal → beta (TestFlight/internal testing tracks) → staged rollout →
  full; monitor crash-free rate before widening.
- **Over-the-air updates** (where the framework allows JS/asset updates): respect store
  rules, sign and verify updates, keep a rollback.
- **Store listing:** name, description, screenshots, privacy details, support URL, age
  rating, regional availability, localisation. Prepare assets early — review times vary.
- **Review readiness:** demo credentials for reviewers, working links, no placeholder
  content, honest metadata, compliance with current guidelines (payments, content, data
  use).

## 8 · Crash reporting and monitoring

Crash/ANR reporting with symbolication (upload dSYMs/mapping files), release tagging,
breadcrumbs, device/OS dimensions; **crash-free sessions** as an SLO; performance
tracing for startup and slow screens; remote config/feature flags for kill switches.

## 9 · Desktop apps

Installers per OS; **auto-update** with signature verification and rollback; code-signing
and notarisation as the platforms require; per-user vs per-machine install; local data
location and migration; sandboxing and least-privilege file/network access; crash
reports; accessibility and high-DPI; uninstall cleans up. Treat any embedded web view
as a browser: lock down navigation, disable remote code loading, keep the runtime
updated.

## 10 · Testing

Unit and component tests as in web; **device matrix** from analytics (OS versions, small
and large screens, low-end hardware); real-device smoke tests; network throttling;
offline/online transitions; interrupted flows (calls, app switching, low memory);
upgrade-path tests from old installs; accessibility on device; E2E with a device-farm
or emulator in CI for the core journeys.

## 11 · Release checklist (apps)

- [ ] Store privacy disclosures match actual SDK behaviour and the privacy policy
- [ ] Account deletion and data export reachable in-app
- [ ] Forced-upgrade and API-version plan tested
- [ ] Signing keys backed up; rotation/renewal documented
- [ ] Crash reporting symbolicated; crash-free target defined
- [ ] Staged rollout configured with a halt criterion
- [ ] Permissions requested in context; denials handled
- [ ] Accessibility checked with VoiceOver/TalkBack and large text
- [ ] Deep links and push tested cold/warm/background
- [ ] Support contact and in-app feedback path
