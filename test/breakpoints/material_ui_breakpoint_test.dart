import 'package:flutter_test/flutter_test.dart';
import 'package:responsive_breakpoints/responsive_breakpoints.dart';

void main() {
  group('MaterialUIBreakpoint values', () {
    test('small = 0', () => expect(MaterialUIBreakpoint.small.breakpoint, 0));
    test(
      'medium = 600',
      () => expect(MaterialUIBreakpoint.medium.breakpoint, 600),
    );
    test(
      'large = 840',
      () => expect(MaterialUIBreakpoint.large.breakpoint, 840),
    );
  });

  group('MaterialUIBreakpoint ordering', () {
    test('values are strictly ascending', () {
      const v = MaterialUIBreakpoint.values;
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
