---
trigger: always_on
description: SmartServ Retail Flutter POS Frontend Rules for smartserv_pos
---

# SmartServ Retail: Flutter POS Frontend Rules

These rules apply to EVERY task in this project. Read them before writing code. If a request conflicts with a rule, tell the user instead of silently choosing.

## 1. Project facts
- Project: `smartserv_pos`. Targets: Windows desktop and Web.
- Allowed packages: `flutter_riverpod`, `go_router`, `intl`, `equatable`. Do NOT add any other package without asking first and explaining why.
- Data is DUMMY only for now. There is no backend yet.
- Currency is INR, displayed like `Rs 1,029.00`. UI labels are in English.
- Priority order: **SPEED**, then **CLARITY**, then keyboard support, then visual polish. Cashiers work in rush hours.

## 2. Architecture (feature-first, layered)
```text
lib/
  main.dart            only runApp(ProviderScope(child: SmartServApp()))
  app/                 app.dart, router.dart (all routes live here)
  core/
    theme/             ThemeData light + dark, design tokens
    widgets/           reusable, feature-agnostic components
    utils/             money.dart, date helpers, extensions
    shortcuts/         ShortcutScope and the central key map
    hardware/          interfaces for printer, scale, COM port (desktop only)
  data/
    models/            immutable models
    dummy/             dummy data ONLY here
    repositories/      abstract repository + Dummy implementation
  features/<feature>/
    providers/         Riverpod providers for this feature
    widgets/           widgets used ONLY by this feature
    <feature>_screen.dart
```

Dependency rules:
- `features` may import `core` and `data`. A feature must NEVER import another feature. If two features need the same thing, move it to `core` or `data`.
- `core` must not import `features` or `data/repositories`.
- UI never reads dummy data directly: `UI -> provider -> repository -> dummy source`.
- Switching from dummy to a real API must change ONLY `data/repositories` and the provider wiring. No screen code may change.
- Every repository is an abstract class with a Dummy implementation, exposed through a Provider.

## 3. State management (Riverpod)
- Use `Notifier` / `AsyncNotifier` and providers. `setState` only for purely local UI state (focus, text controllers, animations).
- Keep providers small and single-purpose. Derived values (totals, filtered lists) are separate providers that watch the source. Never compute totals inside `build()`.
- `ref.watch` in `build`, `ref.read` in callbacks, `ref.listen` for side effects.
- Use `select` so widgets rebuild only when their slice changes.
- Every `FutureProvider` UI handles `data`, `loading` AND `error`.
- Never store `BuildContext`, widgets or controllers inside providers.

## 4. Money and data rules (critical for billing)
- Store ALL money as `int` paise. Never use `double` for money. Format only at display time via `core/utils/money.dart`.
- Tax percentages are `int`. Rounding is done in ONE pure function that is unit tested.
- Models are immutable, extend `Equatable`, have `const` constructors and `copyWith`.
- IDs are `String`. Dates are UTC `DateTime` internally, formatted only for display.
- Model fields are non-nullable unless "missing" is a real business state.
- Do NOT invent business rules (tax logic, discount rules, commission). If unclear, ask the user, or isolate it in one clearly named function and flag it.

## 5. Reusable component rules
Before writing a widget, check `core/widgets`. If 2+ screens could use it, it goes there. Shared components to build and reuse everywhere:
- `AppButton` (primary / secondary / danger, optional shortcut label, disabled state)
- `NumPad`, `ProductTile`, `CategoryChipBar`, `CartLineTile`, `TotalsPanel`, `StatusBadge`
- `MasterScaffold` (list + form + action bar: Add/Edit/Save/Delete/Cancel/Exit)
- `AppDataTable`, `AppTextField` (label, required mark, error), `SearchField` (auto-focus)
- `ConfirmDialog`, `SlideOverDrawer`, `EmptyState`, `ErrorState`, `LoadingState`, `AppShell`

Component rules:
- Stateless where possible, `const` constructors, small files (aim for under 200 lines).
- Data and callbacks come in through the constructor. No provider access inside `core/widgets`, unless it is a "connected" widget that lives inside a feature.
- No hardcoded colors, font sizes or spacing. Use `Theme.of(context)` and design tokens.
- Split large `build()` methods into small widget CLASSES, not helper methods returning `Widget`.

## 6. Performance rules (POS must feel instant)
- Use `const` widgets wherever possible.
- Every list or grid uses `ListView.builder` / `GridView.builder`. Never a plain `Column` or `ListView(children: ...)` for large data.
- Use stable keys (`ValueKey(id)`) on list items.
- Split cart, catalog and totals into separate widgets, each watching only its own provider. A cart change must not rebuild the whole screen.
- No heavy work (sorting, filtering, formatting big lists) inside `build()`.
- Adding an item to the cart updates the visible cart in the same frame. Never await a network or database call before updating it.
- Search is debounced (about 200 ms) and driven by a provider.
- Avoid heavy shadow / opacity / clip effects on big grids. Animations stay under 150 ms.
- Judge speed with `flutter run --profile` on desktop, not debug mode.

## 7. Keyboard and touch rules
- Every primary POS action works by keyboard AND touch.
- All keys are defined once in `core/shortcuts`. Defaults (change here if the legacy app differs):
  - **Billing:** `F1` PLU/search, `F2` Hold, `F3` Recall, `F4` Discount, `F8` Void/Clear, `F10` Reprint, `F11` Return, `F12` Pay, `Esc` close/back.
  - **Master screens:** `F2` Lookup, `F5` Add, `F6` Edit, `F7` Delete, `F8` Cancel, `F12` Save, `Esc` Exit.
- One key must never mean two different things on the SAME screen.
- Show the shortcut on its button (`AppButton.shortcut`).
- The billing search field is auto-focused and regains focus after any dialog or drawer closes. Barcode scanners type like a keyboard and finish with Enter.
- Logical tab order. Enter submits, Esc cancels, arrow keys move through lists and grids.
- Minimum touch target 48x48. Main POS buttons are at least 56 px high.

## 8. UI/UX rules
- Billing is a split pane: catalog on the left, bill on the right. Use slide-over drawers instead of popup windows. Use clean data tables and status badges.
- `NET AMOUNT` is always large and clearly visible.
- Support light AND dark theme from the first screen via `ColorScheme`.
- Never rely on color alone: status is color plus a text label.
- Text must be readable on both themes. No text under 12 px.
- Layouts adapt using `LayoutBuilder` / breakpoints. No overflow stripes at 1280x720 and 1920x1080.
- Destructive actions (delete, void, day close) always use `ConfirmDialog`.
- Every screen has designed loading, empty and error states.
- Never cut or clip item names: wrap them or use ellipsis with a tooltip.

## 9. Navigation
- `go_router`, all routes in `app/router.dart`, with path constants.
- A shell route holds the top menu and toolbar so they persist across screens.
- Web: every screen has its own URL and survives a refresh.

## 10. Code quality
- `flutter analyze` must show ZERO issues. Follow `analysis_options.yaml`.
- Files `snake_case`, classes `PascalCase`, providers named `xxxProvider`.
- No business logic in widgets. Widgets render state and forward user events.
- No `print()`, no commented-out code, no TODO without a short reason.
- Short, single-purpose functions. Prefer composition over inheritance.
- Comments explain WHY, not what.
- No platform-specific code in `features`. Desktop-only things (printer, COM port, weighing scale, pole display) go behind an interface in `core/hardware`, with a dummy/no-op implementation for web, so the web build never breaks.

## 11. Dummy data rules
- All dummy data lives in `data/dummy` and looks realistic: Indian retail and restaurant (chocolates, snacks, drinks, tables T1..T15, floors, salesmen, GST 5/12/18).
- Generate 500+ products with a helper function (not by hand) to test performance.
- Dummy repositories simulate 100-300 ms latency and can simulate errors behind a flag, so loading and error states are exercised.

## 12. Testing
- Unit tests: money formatting, tax and total calculation, cart add/remove/quantity logic.
- Widget tests: `AppButton`, `NumPad`, `MasterScaffold`, and the add-to-cart flow on billing.
- A change that breaks `flutter analyze` or `flutter test` is not finished.

## 13. How to work
- For any non-trivial task, first give a SHORT plan: files to create or change and which existing components you will reuse. Wait for user OK on big changes.
- Build in small vertical slices (one screen at a time), each one runnable.
- After each slice run `flutter analyze` and `flutter test`. Report the results honestly, including anything that could not be verified.
- Do not refactor unrelated files. Do not rename or move files unless asked.

## 14. Definition of done (per screen)
- [ ] Uses `core/widgets` and feature widgets; no duplicated UI code
- [ ] Works with keyboard shortcuts and touch
- [ ] Light and dark theme checked
- [ ] Loading, empty and error states present
- [ ] No overflow at 1280x720 and 1920x1080
- [ ] Money handled in paise
- [ ] `flutter analyze` clean, tests pass
- [ ] Dummy repository used through a provider (no direct dummy access from UI)
