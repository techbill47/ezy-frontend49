# AGENTS.md (ezy-frontend, Flutter)

Updated Nov 21 2026. Read this first. Copy this file to the frontend repo as `AGENTS.md`.

Shared project entry point: read the root `AGENTS.md` and `CHANGELOG.md` first. This file supplements those rules for Flutter implementation.

## Rule 0: Tontu's decisions win

Decisions Tontu makes in chat carry more weight than anything written in `AGENTS.md`, `PRODUCT-SPEC.md`, `DECISIONS.md` or any other `.md` file. If a file and a chat decision disagree, follow the chat decision and say so. Do not turn a Proposed item into a requirement. If something is unclear, ask before coding.

Read before any task: `PRODUCT-SPEC.md`, `SCREENS-SPEC.md`, `BLE-SIGNAL-SPEC-v2.md`, `DECISIONS.md`, `OPEN-DECISIONS.md`, `REBUILD-PLAN.md`.

## What this repo is

One Flutter app for Android and iPhone, used by students and class coordinators, talking to the Express API at `/api/v1`. Native Kotlin (Android) and Swift (iPhone) Bluetooth modules sit behind one Flutter transport interface. `flutter_blue_plus` and `flutter_ble_peripheral` are removed and must not return.

## Product rules the app must follow

- Everyone registers as a student. No role choice, no coordinator code. A Refresh icon in Settings (also run at login) downloads the signed role grant, class, courses and filters; then a Switch icon appears in the bottom nav and toggles Student view and Coordinator view of the same account (not a second login). Check the grant signature and expiry locally; switching works offline after the first load and lasts the semester. Never edit or trust a role flag from plain storage.
- Offline first. Starting a session, broadcasting, hearing the signal, confirming and queueing check-ins work offline. Send confirmed check-ins immediately when online; show coordinator feed entries only after server acceptance. Registration, login, PIN change, course creation/enrollment, appointments, payments and server reports need internet. Show the offline banner and say which action needs internet. A configured fee lockout disables service after its deadline.
- Signal version 02 only (marker `EA5E`, version `02`, 16 bytes). The native layer is payload-agnostic and returns service IDs; Flutter checks marker, version and course filter. The student phone stores filters for own-class courses and enrolled lower-level carryovers when that school flag is on.
- Confirmation before saving: fingerprint or Face ID, then the phone passcode. If the phone has no screen lock, use the local check-in PIN, stored only on the phone in Keystore or Keychain-backed storage, locked after 5 wrong tries. Never use the account PIN for check-in. Nothing is saved before confirmation.
- Offline queue: every unsynced check-in shows a countdown for the inclusive 14-day window from session end. After expiry delete its signal payload and keep an "expired, not marked" note. Give the queue a format number; on update convert old items and never delete an item whose conversion fails. Demo-v0 queues are not carried over. Local reminder a few days before expiry.
- One phone per account. If the server says the device is not allowed, show the reset message, do not retry.
- At launch all coordinator phones keep EZY open with screen awake; students scan with the app open. Android foreground-service support is enabled only for device/OS combinations that pass the recorded test matrix.
- Second or backup coordinator: scan the starter's QR (screen only, short-lived, never saved) and broadcast the same session. Behind the school flag.
- Hall beacon: optional step in Start session and a "Beacon live" chip. Behind a feature check; no beacon is required.
- School settings arrive at login and are stored. Hide a switched-off feature (carryovers, backup coordinators, fee, wallet, Note Hub).
- Registration: show consent before collecting account details; then school, department, level, matricule, name, phone, PIN. Offer an optional live face photo after account creation; skip/failure uses initials.
- Reports: matricule beside name, alphabetical. PDF built in the app, works offline from cache.
- Fee, wallet and Note Hub screens are built behind switches and only after attendance is solid.

## Design

Logo: five-node green molecule on near-black rounded square. Start palette: dark navy `#0C1B2A`, neon green `#00FF87` (light mode `#008040`), pill buttons, 16px cards, Material 3. Follow Tontu's final screens when they exist. Every screen has loading, error and empty states. Use the shared components named in `SCREENS-SPEC.md`. Onboarding carousel and the Tekcon splash show only once after install.

## State and storage

Keep tokens and the role grant in `flutter_secure_storage`, not shared preferences. App data survives updates. Never change the server signing secret casually. Keep session secrets in secure storage and never send them anywhere but the upload call.

## Working rules

- One milestone per task, one branch per task, pull request into main, never push to main.
- Run `flutter analyze` and the tests, and report the result honestly, including failures that predate your change.
- No screen imports a BLE plugin. Bluetooth goes through the transport interface only.
- Smallest slice first; no extras that are not in `SCREENS-SPEC.md`.
- Never log PINs, tokens or secrets.
- The app asks `GET /api/v1/app-version` on start: below recommended is a banner, below minimum is a message, and app-version enforcement never blocks offline capture. An enabled fee lockout after its configured deadline does block service; preserve queued check-ins and sync them after payment.
- Release test, every time: install the previous version, log in, save five check-ins offline, update, confirm still logged in and all five sync.

## Required end-of-task file updates

- Before finishing any frontend task that changes project files, review all changed files and update any affected companion files; editing only the requested widget or screen is not enough when its behavior or contract changed.
- When a screen's requirements, navigation, visible states, fields, or API behavior change, update `SCREENS-SPEC.md` and its API crosswalk. If API fields/routes change, update `API-CONTRACT.md` and every affected screen/spec reference. Record product decisions only in `DECISIONS.md`; leave unresolved inputs in `OPEN-DECISIONS.md`.
- Add a dated entry at the top of `CHANGELOG.md` for every task that changes project files, including implementation-only work. State the reason, impacted files/areas, checks actually run, and open items. Keep newest first.
- Inspect the final diff, or the changed files and references if no Git repository is present. Confirm no stale documentation, broken cross-references, unrelated edits, or unreported validation gaps remain.
- For read-only questions or reviews that change no project files, do not create a changelog entry. Do not claim checks that were not run.

## Real-phone status

Only Android scanning is proven (including a 2016 phone). Android broadcasting and all iPhone behaviour are untested. Do not mark a pairing as passed until measured, and record results in `BLE-SIGNAL-SPEC-v2.md`.
