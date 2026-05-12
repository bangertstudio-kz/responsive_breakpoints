# Test Suite Design — responsive_breakpoints

**Date:** 2026-05-12
**Scope:** Full test coverage for the `responsive_breakpoints` Flutter package

## Overview

The package exposes three public surfaces that need tests:

1. **`BreakpointComparison` extension** (`lib/extensions.dart`) — comparison operators on `BreakpointSpec`
2. **`ResponsiveBreakpointTheme<T>`** (`lib/extensions_theme.dart`) — ThemeExtension that resolves breakpoints via `MediaQuery`
3. **Predefined breakpoint enums** (`lib/breakpoints/`) — `AntBreakpoint`, `BootstrapBreakpoint`, `MaterialUIBreakpoint`, `TailwindBreakpoint`

## File Structure

Mirrors `lib/` layout:

```
test/
  breakpoints/
    ant_breakpoint_test.dart
    bootstrap_breakpoint_test.dart
    material_ui_breakpoint_test.dart
    tailwind_breakpoint_test.dart
  extensions_test.dart
  extensions_theme_test.dart
```

The existing empty `test/mediarequest_test.dart` will be removed.

## Test Cases

### `extensions_test.dart` (unit tests, no Flutter)

Tests `BreakpointComparison` operators using a minimal `BreakpointSpec` stub.

| Operator | Case | Expected |
|---|---|---|
| `>` | left > right | `true` |
| `>` | left == right | `false` |
| `>` | left < right | `false` |
| `<` | left < right | `true` |
| `<` | left == right | `false` |
| `<` | left > right | `false` |
| `<=` | left < right | `true` |
| `<=` | left == right | `true` |
| `<=` | left > right | `false` |
| `>=` | left > right | `true` |
| `>=` | left == right | `true` |
| `>=` | left < right | `false` |

### `extensions_theme_test.dart` (widget tests)

Uses `WidgetTester` to build a minimal `MaterialApp` with `ResponsiveBreakpointTheme<BootstrapBreakpoint>` injected into `ThemeData.extensions`.

| Method | Case | Expected |
|---|---|---|
| `resolveBreakpoint` | width below first breakpoint (e.g. 400px) | `xs` |
| `resolveBreakpoint` | width exactly at sm boundary (576px) | `sm` |
| `resolveBreakpoint` | width between sm and md (700px) | `sm` |
| `resolveBreakpoint` | width above last breakpoint (2000px) | `xxl` |
| `of<T>()` | theme present in context | correct breakpoint |
| `of<T>()` | theme absent from context | assertion error |
| `copyWith` | new breakpoints list | uses new list |
| `copyWith` | no args | original breakpoints preserved |
| `lerp` | `t = 0.0` | returns `this` |
| `lerp` | `t = 0.49` | returns `this` |
| `lerp` | `t = 0.5` | returns `other` |
| `lerp` | `other == null` | returns `this` |
| `type` | getter | `ResponsiveBreakpointTheme<BootstrapBreakpoint>` |

### `test/breakpoints/*_test.dart` (unit tests)

Each enum file tests:
1. **Breakpoint values** — each enum member has the correct numeric value per spec
2. **Ordering** — values are strictly ascending via `>` operator

#### AntBreakpoint expected values
`xs=0, sm=576, md=768, lg=992, xl=1200, xxl=1600`

#### BootstrapBreakpoint expected values
`xs=0, sm=576, md=768, lg=992, xl=1200, xxl=1400`

#### MaterialUIBreakpoint expected values
`small=0, medium=600, large=840`

#### TailwindBreakpoint expected values
`xs=0, sm=640, md=768, lg=1024, xl=1280, xxl=1536`

## Implementation Notes

- Enum tests use pure Dart `test` package (no `flutter_test` widget infrastructure needed).
- Widget tests use `tester.binding.window.physicalSizeTestValue` / `MediaQuery` override to simulate screen width.
- `of<T>()` assertion test uses `expect(() => ..., throwsAssertionError)` — asserts are enabled in Flutter test environment by default.
- All tests use `BootstrapBreakpoint` as the canonical widget test fixture (most breakpoints, widely recognized).
