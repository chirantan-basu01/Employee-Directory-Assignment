# Employee Directory

Flutter implementation of an Employee Directory. Four screens — Dashboard, Department View, Employee List, Employee Details — with search, filter, sort, responsive layout, skeleton loading, and an animated floating navigation, backed by a mock JSON API. The app opens on the Dashboard.

## Screenshots

| Dashboard | Departments |
|:---:|:---:|
| <img src="screenshots/dashboard.png" width="300" alt="Dashboard — KPI tiles, headcount donut, recent joiners"> | <img src="screenshots/departments.png" width="300" alt="Department view — color-coded cards with headcount, roles, locations"> |

| Employee list | Search |
|:---:|:---:|
| <img src="screenshots/employee_list.png" width="300" alt="Employee list — search, department filter chips, sort, cards"> | <img src="screenshots/search.png" width="300" alt="Search narrowing the directory"> |

## Setup

Requires Flutter (Dart SDK ≥ 3.10).

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # freezed / riverpod / go_router codegen
flutter run                                                # any device: iOS, Android, web, desktop
```

Quality gates:

```bash
flutter analyze                                            # zero issues
flutter test                                               # unit + widget tests
flutter test integration_test -d <device>                  # end-to-end sweep of all 4 screens
```

## Architecture

The assignment's React stack maps onto Flutter as follows:

| Assignment | Here |
|---|---|
| React + TypeScript | Flutter + Dart |
| Tailwind (design tokens) | Central Material 3 theme: `AppColors`, `AppSpacing`, type scale in `lib/core/theme/app_theme.dart` |
| Redux/Zustand | Riverpod with codegen (`@riverpod`) |
| Routing | go_router with typed, generated routes (`go_router_builder`) |
| json-server | dio + `MockApiInterceptor` serving `assets/mock_data/employees.json` with 500–900 ms simulated latency |

Strict layering — UI → providers → repository → dio:

- **Centralized API handling:** every request goes through `EmployeeRepository` (`lib/services/`), the app's single API surface. Endpoints: `/employees`, `/employees/:id`, `/departments`, `/dashboard` (aggregates computed by the interceptor from one dataset).
- **Predictable state:** async server data is `AsyncValue` from `@riverpod` futures; ephemeral UI state (search query, department filter, sort) is small notifiers; the visible list is a derived provider over a pure function (`applyEmployeeFilters`) that is unit-tested directly.
- **Loading/error handling:** one shared `AsyncValueView` widget gives every screen the same contract — shimmer skeleton on first load, error card with retry (`ref.invalidate`), previous data kept during recomputes so typing never flickers.
- **Responsive:** breakpoint 840 px switches the floating bottom nav ↔ `NavigationRail`; grids size themselves with `SliverGridDelegateWithMaxCrossAxisExtent` (1 column on phones, 2–3 on wide screens); the dashboard column caps at 720 px on desktop.
- **Navigation & motion:** floating pill bottom nav (blurred translucent capsule, content scrolls behind it) with animated selection — elastic icon pop, expanding tinted pill, label weight shift. Tab switches cross-fade with a subtle scale via go_router's `navigatorContainerBuilder`; every tab keeps its state (scroll, filters, pushed routes) in a persistent branch `Stack`. Honors reduced-motion.
- **Dashboard:** KPI tiles with tinted icon bubbles plus an fl_chart donut of headcount share — fixed department hues (colorblind-validated palette), 2 px slice gaps, total in the center, counts/percentages in the legend, touch-to-highlight slices.
- **Performance:** `const` constructors throughout, private widget classes for rebuild scoping, builder-based grids/lists (lazy children), derived state recomputes only on input change; inactive tab branches pause their tickers.

## Folder structure

```
docs/                 # context-engineering files + AI workflow report + plan
assets/mock_data/     # mock dataset (48 employees, 6 departments)
lib/
  core/               # theme, dio client + mock interceptor, shared widgets, formatters
  models/             # freezed models (Employee, Department, DashboardStats)
  services/           # EmployeeRepository — centralized API layer
  features/
    employees/        # list + details screens, search/filter/sort providers
    departments/      # department view
    dashboard/        # KPI tiles, headcount donut (fl_chart), recent joiners
  router/             # typed routes + animated shell (floating nav, tab transitions)
integration_test/     # end-to-end flow test (runs against the real mock API)
test/                 # unit tests (filter/sort logic) + widget tests (list screen)
```

## AI workflow

Development was AI-assisted end to end (opencode in the terminal/VS Code), steered by the reusable context files in `docs/` — `frontend-architecture.md`, `ui-guidelines.md`, `component-standards.md`, `frontend-security.md`, `frontend-testing.md`.

## Design notes

Visual identity is a "staff register": ink-navy foundation, Space Grotesk display over Inter body, IBM Plex Mono employee-ID stamps, and a department color system (one hue per department, threaded through avatar rings, filter chips, department cards, and the dashboard donut) so department identity reads consistently across all four screens. The department palette is validated for lightness, chroma, colorblind separation, and contrast. Details in `docs/ui-guidelines.md`.
