import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:responsive_breakpoints/responsive_breakpoints.dart';

ThemeData _theme() => ThemeData(
  extensions: const [
    ResponsiveBreakpointTheme(breakpoints: BootstrapBreakpoint.values),
  ],
);

Widget _app({required double width, required Widget child}) => MaterialApp(
  theme: _theme(),
  home: MediaQuery(
    data: MediaQueryData(size: Size(width, 800)),
    child: child,
  ),
);

void main() {
  group('resolveBreakpoint', () {
    testWidgets('returns xs for width below sm (400px)', (tester) async {
      late BootstrapBreakpoint result;
      await tester.pumpWidget(
        _app(
          width: 400,
          child: Builder(
            builder: (ctx) {
              result = ResponsiveBreakpointTheme.of<BootstrapBreakpoint>(ctx);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(result, BootstrapBreakpoint.xs);
    });

    testWidgets('returns sm for width exactly at sm boundary (576px)', (
      tester,
    ) async {
      late BootstrapBreakpoint result;
      await tester.pumpWidget(
        _app(
          width: 576,
          child: Builder(
            builder: (ctx) {
              result = ResponsiveBreakpointTheme.of<BootstrapBreakpoint>(ctx);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(result, BootstrapBreakpoint.sm);
    });

    testWidgets('returns sm for width between sm and md (700px)', (
      tester,
    ) async {
      late BootstrapBreakpoint result;
      await tester.pumpWidget(
        _app(
          width: 700,
          child: Builder(
            builder: (ctx) {
              result = ResponsiveBreakpointTheme.of<BootstrapBreakpoint>(ctx);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(result, BootstrapBreakpoint.sm);
    });

    testWidgets('returns xxl for width above last breakpoint (2000px)', (
      tester,
    ) async {
      late BootstrapBreakpoint result;
      await tester.pumpWidget(
        _app(
          width: 2000,
          child: Builder(
            builder: (ctx) {
              result = ResponsiveBreakpointTheme.of<BootstrapBreakpoint>(ctx);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(result, BootstrapBreakpoint.xxl);
    });
  });

  group('of<T>()', () {
    testWidgets('returns correct breakpoint from context (lg at 992px)', (
      tester,
    ) async {
      late BootstrapBreakpoint result;
      await tester.pumpWidget(
        _app(
          width: 992,
          child: Builder(
            builder: (ctx) {
              result = ResponsiveBreakpointTheme.of<BootstrapBreakpoint>(ctx);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(result, BootstrapBreakpoint.lg);
    });

    testWidgets('throws AssertionError when theme not in extensions', (
      tester,
    ) async {
      late BuildContext captured;
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (ctx) {
              captured = ctx;
              return const SizedBox();
            },
          ),
        ),
      );
      expect(
        () => ResponsiveBreakpointTheme.of<BootstrapBreakpoint>(captured),
        throwsAssertionError,
      );
    });
  });

  group('copyWith', () {
    test('updates breakpoints when provided', () {
      const original = ResponsiveBreakpointTheme(
        breakpoints: BootstrapBreakpoint.values,
      );
      final subset = [BootstrapBreakpoint.xs, BootstrapBreakpoint.md];
      final copy = original.copyWith(breakpoints: subset);
      expect(copy.breakpoints, subset);
    });

    test('preserves breakpoints when no args', () {
      const original = ResponsiveBreakpointTheme(
        breakpoints: BootstrapBreakpoint.values,
      );
      final copy = original.copyWith();
      expect(copy.breakpoints, BootstrapBreakpoint.values);
    });
  });

  group('lerp', () {
    test('returns this when t < 0.5', () {
      const a = ResponsiveBreakpointTheme(
        breakpoints: BootstrapBreakpoint.values,
      );
      const b = ResponsiveBreakpointTheme(
        breakpoints: [BootstrapBreakpoint.xs, BootstrapBreakpoint.sm],
      );
      expect(a.lerp(b, 0), same(a));
      expect(a.lerp(b, 0.49), same(a));
    });

    test('returns other when t >= 0.5', () {
      const a = ResponsiveBreakpointTheme(
        breakpoints: BootstrapBreakpoint.values,
      );
      const b = ResponsiveBreakpointTheme(
        breakpoints: [BootstrapBreakpoint.xs, BootstrapBreakpoint.sm],
      );
      expect(a.lerp(b, 0.5), same(b));
      expect(a.lerp(b, 1), same(b));
    });

    test('returns this when other is null', () {
      const a = ResponsiveBreakpointTheme(
        breakpoints: BootstrapBreakpoint.values,
      );
      expect(a.lerp(null, 0.5), same(a));
    });
  });

  group('type', () {
    test('returns ResponsiveBreakpointTheme<BootstrapBreakpoint>', () {
      const theme = ResponsiveBreakpointTheme(
        breakpoints: BootstrapBreakpoint.values,
      );
      expect(theme.type, ResponsiveBreakpointTheme<BootstrapBreakpoint>);
    });
  });
}
