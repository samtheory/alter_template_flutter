import 'package:flutter_test/flutter_test.dart';

import 'package:alter_template_flutter/core/utils/debouncer.dart';

/// Debouncer Test Suite
/// 
/// Tests for debouncer and throttler utilities.
void main() {
  group('Debouncer', () {
    test('should debounce rapid calls', () async {
      int callCount = 0;
      final debouncer = Debouncer(milliseconds: 100);

      // Call rapidly
      for (int i = 0; i < 5; i++) {
        debouncer.run(() => callCount++);
      }

      // Wait for debounce to complete
      await Future.delayed(const Duration(milliseconds: 150));

      // Should only be called once
      expect(callCount, 1);

      debouncer.dispose();
    });

    test('should cancel pending call on dispose', () async {
      int callCount = 0;
      final debouncer = Debouncer(milliseconds: 100);

      debouncer.run(() => callCount++);
      debouncer.dispose();

      await Future.delayed(const Duration(milliseconds: 150));

      expect(callCount, 0);
    });

    test('isActive should return correct status', () async {
      final debouncer = Debouncer(milliseconds: 100);

      expect(debouncer.isActive, false);

      debouncer.run(() {});
      expect(debouncer.isActive, true);

      await Future.delayed(const Duration(milliseconds: 150));
      expect(debouncer.isActive, false);

      debouncer.dispose();
    });
  });

  group('Throttler', () {
    test('should throttle rapid calls', () async {
      int callCount = 0;
      final throttler = Throttler(milliseconds: 100);

      // Call rapidly - only first should execute
      for (int i = 0; i < 5; i++) {
        throttler.run(() => callCount++);
      }

      // Should only be called once immediately
      expect(callCount, 1);

      // Wait for throttle to reset
      await Future.delayed(const Duration(milliseconds: 150));

      // Now should work again
      throttler.run(() => callCount++);
      expect(callCount, 2);

      throttler.dispose();
    });

    test('should reset throttler', () {
      int callCount = 0;
      final throttler = Throttler(milliseconds: 100);

      throttler.run(() => callCount++);
      expect(callCount, 1);
      expect(throttler.canRun, false);

      throttler.reset();
      expect(throttler.canRun, true);

      throttler.run(() => callCount++);
      expect(callCount, 2);

      throttler.dispose();
    });
  });
}
