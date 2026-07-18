# Component Standards

## Reuse ladder

Before writing a widget, in order:

1. Does a shared widget in `lib/core/widgets/` already cover it? (`EmployeeCard`, `EmployeeAvatar`, `StatCard`, `SkeletonBox`/`SkeletonCard`/`Shimmer`, `AsyncValueView`.)
2. Does a Material 3 built-in cover it? (`SearchBar`, `FilterChip`, `NavigationBar`, `NavigationRail`, `PopupMenuButton`, `LinearProgressIndicator` — all used here instead of custom builds or packages.)
3. Only then write a new widget.

## Placement

- Used by 2+ features → `lib/core/widgets/`, public class, documented.
- Used by one screen → private `_Widget` class in that screen's file. Promote only when a second consumer appears — not before.

## Widget rules

- Shared widgets are `StatelessWidget` (or `ConsumerWidget`) with data passed in via constructor — no provider reads inside `core/widgets/` except where the widget is explicitly a state consumer (`AsyncValueView` takes the `AsyncValue`, it does not watch).
- Callbacks out (`onTap`, `onChanged`), data in. Widgets don't navigate or mutate state they don't own; screens wire behavior.
- `const` constructors everywhere possible; prefer `const` subtree extraction over `setState` scoping for rebuild control.
- Long builds: extract private widgets, not helper methods returning `Widget` (private classes get their own rebuild scope).

## Separation of concerns

- Screens compose; providers decide; repositories fetch. A screen containing filtering logic or a provider containing widget code is a review-blocker.
- Formatting helpers (dates etc.) live in `lib/core/format.dart`, not inline.

## Naming

- Screens `…Screen`, routes `…Route`, providers `…Provider` (generated), repositories `…Repository`.
- Files snake_case matching the main declaration.
