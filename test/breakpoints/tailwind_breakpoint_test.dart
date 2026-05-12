import 'package:flutter_test/flutter_test.dart';
import 'package:responsive_breakpoints/responsive_breakpoints.dart';

void main() {
  group('TailwindBreakpoint values', () {
    test('xs = 0', () => expect(TailwindBreakpoint.xs.breakpoint, 0));
    test('sm = 640', () => expect(TailwindBreakpoint.sm.breakpoint, 640));
    test('md = 768', () => expect(TailwindBreakpoint.md.breakpoint, 768));
    test('lg = 1024', () => expect(TailwindBreakpoint.lg.breakpoint, 1024));
    test('xl = 1280', () => expect(TailwindBreakpoint.xl.breakpoint, 1280));
    test('xxl = 1536', () => expect(TailwindBreakpoint.xxl.breakpoint, 1536));
  });

  group('TailwindBreakpoint ordering', () {
    test('values are strictly ascending', () {
      const v = TailwindBreakpoint.values;
      for (var i = 0; i < v.length - 1; i++) {
        expect(
          v[i] < v[i + 1],
          isTrue,
          reason: '${v[i]} should be < ${v[i + 1]}',
        );
      }
    });
  });
}
