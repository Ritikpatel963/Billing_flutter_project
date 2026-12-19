# Billing client architecture

This is a Flutter client for a multi-outlet point of sale product. The code is organized by business feature so features can grow independently while using a small, stable shared foundation.

## Source layout

```text
lib/
  main.dart                      App entry point only
  app/                           App composition, routes, and global theme
  core/                          Cross-feature technical infrastructure
    config/ constants/ errors/ network/ storage/ utils/
  shared/                        Reusable UI and simple shared models
    models/ widgets/
  features/                      Business capabilities, isolated by feature
    auth/ dashboard/ catalog/ orders/ tables/ payments/
    inventory/ customers/ suppliers/ staff/ reports/ settings/ outlets/
      data/                       API, persistence, and repository implementations
      domain/                     Business entities, repository contracts, use cases
      presentation/               Screens, feature widgets, and state management
```

## Dependency direction

- `app` composes the application and may depend on feature presentation entry points.
- A feature's `presentation` layer calls its `domain` layer; it does not call HTTP or storage directly.
- A feature's `data` layer implements contracts declared in `domain` and owns API/serialization details.
- `core` contains technical pieces with no business rules. `shared` contains UI/models that are genuinely reused.
- Feature code should not import another feature's private implementation. Share a stable contract or move truly generic code to `shared`/`core`.

## Adding a capability

Start with the smallest required layers inside its feature. Add `data`, `domain`, or `presentation` subfolders as needed; do not create empty abstractions just to fill the template. Register screens in `app/router/app_router.dart`. Keep feature state local until a real cross-screen or cross-feature need calls for shared state.

## Growth path

Build the foundation in steps: authentication and outlet context; catalog and menu; order and table workflows; payment integration; inventory and purchasing; staff permissions; then reporting and settings. Keep API base URLs and environment selection in `core/config`, credentials out of source control, and external payment/provider integrations behind feature-owned interfaces. Add persistence and offline synchronization only with explicit data ownership and conflict rules.

The current dashboard is intentionally a starter screen. No backend, payment processing, authentication, or business workflows are implemented yet.
