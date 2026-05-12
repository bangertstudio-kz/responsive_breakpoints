import 'package:flutter_test/flutter_test.dart';
import 'package:responsive_breakpoints/responsive_breakpoints.dart';

void main() {
  group('AntBreakpoint values', () {
    test('xs = 0', () => expect(AntBreakpoint.xs.breakpoint, 0));
    test('sm = 576', () => expect(AntBreakpoint.sm.breakpoint, 576));
    test('md = 768', () => expect(AntBreakpoint.md.breakpoint, 768));
    test('lg = 992', () => expect(AntBreakpoint.lg.breakpoint, 992));
    test('xl = 1200', () => expect(AntBreakpoint.xl.breakpoint, 1200));
    test('xxl = 1600', () => expect(AntBreakpoint.xxl.breakpoint, 1600));
  });

  group('AntBreakpoint ordering', () {
    test('values are strictly ascending', () {
      const v = AntBreakpoint.values;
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
