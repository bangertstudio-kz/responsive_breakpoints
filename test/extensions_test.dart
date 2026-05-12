import 'package:flutter_test/flutter_test.dart';
import 'package:responsive_breakpoints/breakpoint_spec.dart';
import 'package:responsive_breakpoints/extensions.dart';

enum _B implements BreakpointSpec {
  small(100),
  medium(200);

  const _B(this.breakpoint);

  @override
  final double breakpoint;
}

void main() {
  const small = _B.small;
  const medium = _B.medium;

  group('BreakpointComparison >', () {
    test('true when left > right', () => expect(medium > small, isTrue));
    test('false when equal', () => expect(medium > medium, isFalse));
    test('false when left < right', () => expect(small > medium, isFalse));
  });

  group('BreakpointComparison <', () {
    test('true when left < right', () => expect(small < medium, isTrue));
    test('false when equal', () => expect(small < small, isFalse));
    test('false when left > right', () => expect(medium < small, isFalse));
  });

  group('BreakpointComparison <=', () {
    test('true when left < right', () => expect(small <= medium, isTrue));
    test('true when equal', () => expect(small <= small, isTrue));
    test('false when left > right', () => expect(medium <= small, isFalse));
  });

  group('BreakpointComparison >=', () {
    test('true when left > right', () => expect(medium >= small, isTrue));
    test('true when equal', () => expect(medium >= medium, isTrue));
    test('false when left < right', () => expect(small >= medium, isFalse));
  });
}
