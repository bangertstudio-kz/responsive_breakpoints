import 'package:flutter_test/flutter_test.dart';
import 'package:responsive_breakpoints/breakpoint_spec.dart';

void main() {
  group('BreakpointSpec', () {
    test('stores breakpoint value', () {
      const spec = BreakpointSpec(breakpoint: 768);
      expect(spec.breakpoint, 768);
    });
  });
}
