# Frontend Architecture

Guiding context for AI-assisted development on this project. Keep this file open in the AI tool's context when generating or refactoring code.

## Stack

| Concern | Choice |
|---|---|
| Framework | Flutter (Material 3) |
| Language | Dart |
| State management | Riverpod with `riverpod_generator` codegen (`@riverpod`) |
| Routing | go_router with `go_router_builder` typed routes |
| Models | freezed + json_serializable (immutable, codegen) |
| HTTP | dio, with `MockApiInterceptor` serving bundled JSON |

## Layering

```
UI (features/*/…_screen.dart)
  → providers (features/*/…_providers.dart)      # state + derived data
    → repository (services/employee_repository.dart)  # single API surface
      → dio client (core/network/api_client.dart)     # transport + mock interceptor
```

Rules:

- Screens never call dio or the repository directly — always through providers.
- All API access goes through `EmployeeRepository`. Adding an endpoint means one repository method + one provider.
- Derived state (filtering, sorting) lives in providers as pure functions (`applyEmployeeFilters`) so it is unit-testable without widgets.
- Models are immutable freezed classes; JSON parsing only in `fromJson`.

## Folder structure

```
lib/
  core/        # cross-feature: theme, network, shared widgets, formatters
  models/      # freezed data classes
  services/    # repositories (centralized API handling)
  features/    # one folder per feature: screen(s) + providers
  router/      # typed routes + responsive navigation shell
assets/mock_data/   # mock API dataset
```

## State management standards

- Async server data: `@riverpod Future<T>` providers; UI consumes `AsyncValue<T>` through the shared `AsyncValueView` widget (skeleton on first load, error + retry, previous data kept during recomputes).
- Ephemeral UI state (query, filter, sort): small `@riverpod` Notifier classes.
- No `setState` for anything shared between widgets.
- Retry = `ref.invalidate(provider)`.

## Mock API contract

`GET /employees`, `GET /employees/:id`, `GET /departments`, `GET /dashboard` — served by `MockApiInterceptor` from `assets/mock_data/employees.json` with 500–900 ms simulated latency. `/departments` and `/dashboard` are computed aggregates of the same dataset. To point at a real backend, remove the interceptor and set `baseUrl`.
