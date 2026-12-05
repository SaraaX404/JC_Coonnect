# CLAUDE.md — JC Connect mobile app (Flutter)

Rules for anyone (human or AI agent) changing this repository. Read this before every task.

**JC Connect** is the community app for Jamaica College: students, parents, teachers/coaches and old boys. The backend is the JSC school platform API in `../jsc_be/` (Django + DRF, multi-tenant, OpenAPI schema in `../jsc_be/openapi.yml`). Never edit the backend from here.

Conventions follow the sibling apps `../paw-book/tailcare-mobile` (the stricter reference: read its `CLAUDE.md` when unsure) and `../TeacherManager/teacher_manager_mobile` (the `lib/src/` layout).

## Commands

Flutter and Dart run through **fvm** (version pinned in `.fvmrc`, 3.50.1).

```bash
make get        # fvm flutter pub get
make gen        # regenerate lib/l10n/generated from the ARB file
make api        # copy ../jsc_be/openapi.yml and regenerate packages/jc_api (commit both)
make format     # dart format (hand-written code only)
make check      # format check, analyze (infos are fatal), check_strings, tests. CI runs this.
make test       # all tests; make test t=test/some_test.dart for a subset
make run        # fvm flutter run (env/dev.json)
make seed       # add the dummy data the app needs to the local backend (never clears anything)
```

Run `make check` before you say a change is done.

## Where things are

```
lib/
  main.dart                     runApp only
  l10n/                         app_en.arb, l10n.dart (context.l10n), generated/ (committed, never edited)
  src/
    app/app.dart                MaterialApp.router: theme, localisation
    app/router.dart             GoRouter: every route and its screen
    core/                       generic building blocks, no feature knowledge
      theme/                    JcColors, JcTextStyles
      widgets/                  Jc* components used by 2+ features (JcScaffold, JcButton, JcInput, JcPanel…)
      routing/routes.dart       Routes: every path (Routes.event(id))
      network/api.dart          dioProvider (base URL, X-Client: mobile), jcApiProvider, apiCall, ApiException, originFor
      network/auth_interceptor.dart  bearer token on every call; one refresh on 401, then retry; refused → session expired
      network/api_page.dart     ApiPage, cursorOf (meta.next), PagedItems (infinite lists without duplicate rows)
      session/token_store.dart  TokenStore: tokens in flutter_secure_storage only; sessionExpiredProvider (router → /session-expired)
      utils/show_message.dart   showMessage (snackbar)
      utils/show_toast.dart     showToast (Figma top toast: success / info / error)
    features/<name>/
      domain/                   pure Dart types (JcRole, SignUpData, EventRecord)
      data/                     <name>_repository.dart (API calls + its provider), mock_<name>.dart demo content
      presentation/             screens; presentation/widgets/ for widgets only this feature uses
tool/check_strings.dart         fails CI on hard-coded user-facing strings
tool/generate_api.sh            make api: openapi.yaml → packages/jc_api
tool/seed_dev_backend.py        make seed: dummy data for the local backend (adds only)
docs/figma.md                   every Figma screen with its node id
api/                            openapi.yaml (copy of the backend's), swagger_parser.yaml
packages/jc_api/                GENERATED API client (never edit)
```

Features today: `auth` (welcome, login, reset password), `onboarding` (sign-up flow: role → account → verify → role details (students then add guardians) → terms → review → submitted), `events` (live API: list with search, chips, filter sheet and month calendar; details with RSVP, reactions and comments; participants; all comments; donate with Stripe PaymentSheet), `education` (live API for grade, terms, subjects and children: first-time and update subject picker saved on the server, home, subject page, guardian's choose-child and read-only child overview; demo data in `mock_education.dart` for lessons, the lesson viewer with simulated playback, comments, sharing, search with filters and the exam timetable), `calendar` (my calendar: week/month, filters), `home` (the hub after login: area tiles, upcoming events, news). The bottom bar is `core/widgets/jc_bottom_nav.dart`.

## Rules

### Principles
- **KISS / YAGNI.** Build what the task needs, nothing "for later". No interfaces with one implementation, no use-case classes that only forward a call.
- **Smallest complete change.** Touch only what the task needs, but finish it: strings, tests, this file if a convention changed.
- **Figma is the visual truth.** See "Figma (UI work)" below.

### Figma (UI work)
- File **Nexspace-Education**, key `UJQtvLPbyeS4uIIqyWYH1T`, page **Mobile App** (`14001:2`): https://www.figma.com/design/UJQtvLPbyeS4uIIqyWYH1T/Nexspace-Education?node-id=14001-2
- **`docs/figma.md` lists every screen with its node id** (Login, Registration Flow, Home and My calendar, Events, Education student and parent, Sports, multi-day Sports). Look the frame up there; never call `get_metadata` on the whole page (about 5 MB, wastes a call).
- **Calls are rationed**: the account is a View seat with a small Figma MCP call limit. Per screen: `create_session` once per task, read the `figma-design-to-code` skill (MCP resource `skill://figma/figma-design-to-code/SKILL.md`), then one `get_design_context` on the richest frame (it carries the screenshot and asset downloads). Other states of the same screen: build from that call plus the frame names in the index; call again only when a state looks structurally different.
- **When Figma answers "tool call limit"**: stop calling it. Build from the screenshots the user pasted, reuse existing widgets, and list in the final report what was not checked against Figma. Illustrations can't be invented: ask the user to export them (SVG or PNG) into `assets/`.
- Match spacing, copy, states and field order; don't redesign. Copy goes into the ARB file exactly as in Figma.
- `assets/illustrations/home_*.png` and `assets/demo/*` are cut from a screenshot while Figma was locked: replace them with Figma exports at the same paths when possible.
- Assets: download through `get_design_context` into `assets/` (icons `assets/icons/*.svg` via `flutter_svg`, illustrations `assets/illustrations/`); never reference Figma asset URLs. The `skills/figma-onboarding-validation` workflow applies to onboarding UI.
- A pasted screenshot with no text means: build those screens.

### Structure
- Import direction: `app` → `features` → `core`. `core` never imports a feature.
- Navigate with go_router: `context.push(Routes.x)`. A feature never imports another feature's screens; add the path to `Routes` and the `GoRoute` to `app/router.dart`. Pass ids in the path, not objects (`Routes.event(id)`). Dialogs and sheets still close with `Navigator.pop`.
- A widget used by two or more features lives in `core/widgets`; otherwise in the feature's `presentation/widgets`. Search before writing a new one; extend the existing widget instead of copying it.
- One public widget or class per file (small private helpers can stay). Files `snake_case.dart`; screens end in `Screen`.
- Widgets are classes, not functions returning widgets.
- Package imports only (`package:jc_connect_app/...`). Import Material from `package:material_ui/material_ui.dart`, never `package:flutter/material.dart` (deprecated; deprecated APIs are analyzer errors).

### API and state
- Backend contract: `../jsc_be/openapi.yml`. Every response is an envelope `{data, error: {code, detail}, meta}`.
- **The API client is generated**, never hand-written: `packages/jc_api` (swagger_parser → Retrofit + freezed). `make api` copies `../jsc_be/openapi.yml` to `api/openapi.yaml` and regenerates; commit both. Never edit `packages/jc_api` by hand; CI fails if it doesn't match `api/openapi.yaml`. Calls look like `api.auth.authLoginCreate(body: LoginRequest(...))` (operation id minus `api_v1_`).
- Use the generated models directly where they fit (`SchoolChoice`); add a domain type only when the UI needs a different shape (`LoginNeedsCode`). No 1:1 mappers, no hand-parsed JSON.
- Calls go through a repository in `features/<f>/data/`, wrapped in `apiCall` (from `jcApiProvider`). Repositories throw only `ApiException(status, code)`: `status == null` offline, `0` unreadable response. Screens map it to copy; `ApiException.message` is the fallback.
- State: `flutter_riverpod` plain providers (no codegen yet). Screens that call the API are `ConsumerStatefulWidget`s and read the repository with `ref.read`. Tests override the repository provider with a fake (`test/helpers/fake_auth_repository.dart`, `fake_events_repository.dart`, `fake_education_repository.dart`; fixtures in `event_fixtures.dart` go through the generated `fromJson`); never hit a real server in tests. Optimistic updates (RSVP, reactions, comment likes) take the server's answer after, and roll back on `ApiException`.
- Lists follow `meta.next` (`cursorOf`), 20 per page, through `PagedItems`; never build page numbers.
- Money is integer minor units end to end; format with `eventMoney` (the event's `currency`). Times arrive in UTC; show `.toLocal()`.
- `API_ORIGIN` (scheme + host, no `/api/v1`: the generated paths include it) and `SCHOOL_ID` (the school's uuid, which sign-up needs) come from `env/<env>.json` via `--dart-define-from-file`.

### Localisation
- **No hard-coded user-facing strings.** Every visible or spoken string comes from `lib/l10n/app_en.arb` through `context.l10n`. `tool/check_strings.dart` fails `make check` otherwise.
- Every key has an `@key` description. Name keys `<screen><Purpose>` (`loginForgotPassword`); shared ones start with `common`, bottom nav with `nav`, roles with `role`.
- Use ICU placeholders, `plural` and `select`. Never concatenate translated pieces into a sentence.
- Logic never compares against a translated label (see `_allCategories` in `events_screen.dart`).
- Only English for now. Adding a language = one `app_<locale>.arb` file; if it needs more, the code is wrong.
- After editing the ARB file run `make gen` and commit the generated files.

### Demo data
- Content the backend will serve (events, lessons, subjects, grades, houses, classes, tracks, fundraising numbers) lives in `features/<f>/data/mock_<f>.dart`, **not** in the ARB file. It is not translated on purpose and is excluded from the string check.
- When an endpoint exists, replace the mock with real data; delete the mock constant once nothing uses it.

### Theme
- Theme lives in `core/theme/jc_theme.dart` (used by the app and `test/helpers/pump_app.dart`). Fonts are bundled: Inter is the default; page headings use Barlow Condensed via `JcTextStyles.title`; the code-screen footer uses Public Sans via `JcTextStyles.secureFooter`.
- Colours come from `JcColors`, text styles from `JcTextStyles`. A colour used in two places is a token. One-off Figma colours (avatar tints, Google blue) may stay inline next to their widget.

### Style
- Strict analysis (`strict-casts`, `strict-inference`, `strict-raw-types`), `prefer_const_*`, `require_trailing_commas`, `discarded_futures`. `make analyze` uses `--fatal-infos`.
- Comments explain **why**. No dead code, commented-out code, or TODOs without an issue link.
- Never `print`.

### Testing
- `flutter_test` (add `mocktail` when there is something to mock). Test behaviour: what the user sees and taps.
- Name tests `<what> <when> <expected>`. Every bug fix comes with a test that failed before the fix.
- Don't skip or delete a failing test to get green.

### Local backend and dev data
- Start it with `cd ../jsc_be && docker compose up -d --wait` (Docker Desktop must be running). The database lives in the named volume `pgdata`.
- **Never clear dev data**: no `docker compose down -v`, no deleting rows, no resets, no schema or column changes. To get more dummy data, extend `tool/seed_dev_backend.py` (adds only what is missing, through the backend's services) and run `make seed`.
- The dev school is Jamaica College (`SCHOOL_ID` in `env/dev.json`). The student register holds admission numbers `0001`-`0050` (e.g. `0001` is Kemar Brown). After `make seed` there is a current year 2026-2027, Grades 7-13 with classes `7A`-`13D`, tracks, houses, subjects, departments, 5 sports and 5 clubs.
- Emailed codes (sign-up, login) land in Mailpit: http://localhost:8025.
- Donations only turn `completed` when Stripe's webhook reaches the backend: run `stripe listen --forward-to localhost:8000/api/v1/payments/stripe/webhook` and put the `whsec_…` it prints in `../jsc_be/.env` as `STRIPE_WEBHOOK_SECRET` (restart the api container). Test cards: `4242 4242 4242 4242` (paid), `4000 0025 0000 3155` (3-D Secure), `4000 0000 0000 0002` (declined). The publishable key comes from the API; never put a Stripe key in the app.
- The Android emulator reaches the Mac at `10.0.2.2`; `originFor` in `core/network/api.dart` swaps `localhost` for it. After changing `env/*.json`, restart the app (hot reload keeps the old defines).
- Smoke-test endpoints against the local backend before saying an API change works; never point tests at it.

### Security
- No secrets in the repo. Tokens only in `flutter_secure_storage`. Card data only in Stripe's sheet (`flutter_stripe`; Android needs `FlutterFragmentActivity` and an AppCompat/MaterialComponents theme, already set).
- Never commit real personal data; fixtures use obviously fake data.

## Git
- Work on a branch, one commit per completed step, conventional messages (`feat(events): …`, `refactor: …`).
- `make check` passes before each commit. Commit locally; push or open a PR only when asked.

## Reporting back
- Say what was built, what was verified (tests, local backend, Figma) and what was not, and what the user must do (restart the app, export assets, fill `env/prod.json`).
- Widget tests that check layout use a phone-sized view: `tester.view.physicalSize = const Size(1170, 6000)` with `devicePixelRatio = 3`. An overflow there is a bug to fix, not to hide.
