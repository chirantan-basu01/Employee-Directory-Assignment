# Frontend Testing

## Strategy

Test the logic where it lives; don't duplicate coverage across layers.

1. **Pure logic — unit tests.** Filtering/sorting is a pure function (`applyEmployeeFilters`) precisely so it can be tested without widgets. Any new derived-state logic follows the same pattern: pure function + unit test (`test/employee_filters_test.dart`).
2. **Screen behavior — widget tests.** Override providers with `ProviderScope(overrides: […])` and a `Completer` to script loading → data → error phases deterministically. No network, no asset loading, no real timers (`test/employee_list_screen_test.dart` covers skeleton → cards, search narrowing, empty-state reset).
3. **Codegen + analysis are part of the gate.** `dart run build_runner build` and `flutter analyze` must be clean before commit.

## Conventions

- Fixture builders (`emp(…)` helpers) with defaulted fields — tests state only what they assert.
- Never test generated code (freezed/json/g.dart files) or Flutter framework behavior.
- One test file per unit under test, named `<subject>_test.dart`.
- Async UI assertions: pump explicitly; `pumpAndSettle` only when animations are expected to finish (shimmer repeats forever — assert on skeleton widgets with plain `pump`, complete the future, then settle).

## Commands

```
flutter analyze
flutter test
```

Both run clean at zero issues/failures on `main` at all times.
