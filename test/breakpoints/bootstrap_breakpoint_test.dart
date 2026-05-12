import 'package:flutter_test/flutter_test.dart';
import 'package:responsive_breakpoints/responsive_breakpoints.dart';

void main() {
  group('BootstrapBreakpoint values', () {
    test('xs = 0', () => expect(BootstrapBreakpoint.xs.breakpoint, 0));
    test('sm = 576', () => expect(BootstrapBreakpoint.sm.breakpoint, 576));
    test('md = 768', () => expect(BootstrapBreakpoint.md.breakpoint, 768));
    test('lg = 992', () => expect(BootstrapBreakpoint.lg.breakpoint, 992));
    test('xl = 1200', () => expect(BootstrapBreakpoint.xl.breakpoint, 1200));
    test('xxl = 1400', () => expect(BootstrapBreakpoint.xxl.breakpoint, 1400));
  });

  group('BootstrapBreakpoint ordering', () {
    test('values are strictly ascending', () {
      const v = BootstrapBreakpoint.values;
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
