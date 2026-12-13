# EZY documentation and decision log

Keep newest entries first. Add an entry at the top for every Codex task that changes project files. Record why, files/areas affected, validation actually performed, and unresolved inputs. Update source specs and cross-references as needed; this log is not a substitute for them. Read-only tasks do not need an entry.

## 2026-12-13 — Harden Git ignore rules

- Added ignore rules for Node dependencies, nested build/Gradle output, iOS Pods/Flutter artifacts, local `.env` files, and common credential/secret files.
- Checked tracked paths with `git ls-files`; none of the listed dependency/build artifacts or secret candidates were committed, so no cached files needed removal and local files were left untouched. No `.g.dart` generator is configured, so that extension remains trackable.
- Validation: reviewed ignore patterns and tracked-file scan. No application tests were run.
- Open inputs: none.

## 2026-12-13 — Add startup and view-switch flow

- Implemented the supplied Tekcon wordmark → animated Z loader → student preview sequence, with the same loader when switching between student and coordinator preview views. Kept first-run onboarding and sign-in/registration paths reachable and labeled sample dashboard/sync content as preview-only.
- Applied the supplied EZY Z mark to Android and iOS launcher icons and matched native pre-Flutter launch backgrounds; updated English/French strings, product and screen specs, the startup decision record, and README.
- Validation: generated localization sources and formatted/analyzed the Flutter app; built a debug Android APK for device testing. No automated tests or phone runtime checks were run.
- Open inputs: auth, role-grant, attendance and sync services remain disconnected; test startup on a real Android phone and confirm iOS icon/build behavior in the cloud workflow.

## 2026-12-11 — Implement first mobile design milestone (A1-A9)

- Matched the supplied dark mobile references for the EZY/Tekcon first-run splash, onboarding, login, consent and registration A4/A5 flow. Added shared four-cell PIN input and presentation components for A6 photo, A8 "This is not me", A9 lock/reset, and the A3 device-not-allowed state.
- Updated English and French localization sources, the screen-spec implementation notes and cross references, and the README to identify preview-only data and integrations that remain disconnected.
- Validation: `dart format lib`, `flutter gen-l10n`, and `flutter analyze` completed successfully. No automated tests or device preview were run.
- Open inputs: connect school registration options/auth/report/PIN-reset APIs; provide the published privacy-policy URL and approved consent/retention text; connect camera capture/photo upload. B1-B9, coordinator and HOD website screens remain later milestones.

## 2026-12-11 — Require complete end-of-task updates

- Added explicit root and frontend agent checklists requiring review of all changed files, updates to affected specs/crosswalks, a newest-first changelog entry for every project-file change, and honest validation reporting. Also removed the stale claim that this workspace contains specs only.
- Clarified that read-only tasks do not need changelog entries and corrected the changelog convention from appending to adding at the top.
- Validation: inspected the updated instruction files and changelog. No application tests were run.
- Open inputs: none for this instruction update.

## 2026-12-11 — Flutter frontend foundation

- Created the Android/iOS Flutter app scaffold and configured Material 3 light/dark themes, the EZY palette, reusable logo/buttons/fields/offline/state widgets, and English-first generated localization with a French draft.
- Added the first-install splash, onboarding carousel, consent-before-registration screen, and validated matricule/PIN login UI. Service actions remain placeholders until the API is connected.
- Added secure storage wrapper for access tokens and signed role grants; onboarding completion remains a non-sensitive preference. Set Android minimum API to 24 for the selected storage dependencies and branded native app labels as EZY.
- Validation: `flutter pub get` succeeded and `flutter analyze` reported no issues. No automated tests or device runtime checks were run.
- Open inputs: final French review, API integration, app icon assets, and iOS build/signing workflow.

## 2026-12-10 — Claude review adopted and reconciled

- Reviewed Tontu's pasted Claude conversation and treated the final long prompt as the latest product direction.
- Added admin-controlled carryover course enrollment, student self-service selection from lower department levels, and course filters for enrolled carryovers. Roster validation remains out of scope for now.
- Specified immediate online check-in submission, server-side pending reconciliation, and an accepted-only coordinator live feed. Offline-only check-ins remain on the student phone and are not shown as present to the coordinator until sync.
- Replaced the earlier “sync through fee lockout” assumption with a configurable full-service lockout. The grace duration is unset until the school decides; preserve queued marks and restore sync after payment. Documented the limit of offline enforcement when a device clock can be tampered with.
- Added year progression using the same account, matricule, PIN and profile; the student confirms the next class/level at rollover, with no roster gate and prior attendance retained under its original course/class.
- Added logged-in PIN change surface, device-not-allowed state, expired-grant Refresh state, rejected-session state, unsynced-logout warning, account deletion in the app and web, and admin settings for carryovers/fee activation.
- Wallet transactions use account-PIN step-up as the chosen implementation default. Phone-lock confirmation is documented as intent confirmation, not proof of identity.
- Added local legal-review launch gate for Cameroon Law No. 2024/017 and store account-deletion requirements. Exact data retention periods remain unset pending school/legal review.
- Did not adopt Claude's suggested pilot scope cuts; recorded them as options requiring Tontu's explicit decision.
- Files updated: root and domain agent instructions, product/decision/open-decision/API/screen/rebuild/BLE specs. Created a downloadable spec archive.
- Validation: documentation cross-check only. No application code or tests are in this folder.

## 2026-12-10 — Initial spec reconciliation

- Froze BLE v02 HMAC input and test vectors; defined session expiry, role-grant, idempotency, token and wallet defaults; mapped screens to the API contract.
- Corrected the role-revocation/token interaction so valid sessions started before revocation can still upload.



