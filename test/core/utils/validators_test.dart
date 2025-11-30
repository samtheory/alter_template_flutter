import 'package:flutter_test/flutter_test.dart';

import 'package:alter_template_flutter/core/utils/validators.dart';

/// Validators Test Suite
/// 
/// Tests for form validators to ensure proper validation logic.
/// 
/// ## Run tests
/// ```bash
/// flutter test test/core/utils/validators_test.dart
/// ```
void main() {
  group('Validators', () {
    group('email', () {
      test('should return error for empty email', () {
        expect(Validators.email(''), 'Email is required');
        expect(Validators.email(null), 'Email is required');
      });

      test('should return error for invalid email', () {
        expect(Validators.email('invalid'), 'Please enter a valid email');
        expect(Validators.email('test@'), 'Please enter a valid email');
        expect(Validators.email('@test.com'), 'Please enter a valid email');
      });

      test('should return null for valid email', () {
        expect(Validators.email('test@example.com'), null);
        expect(Validators.email('user.name@domain.org'), null);
      });
    });

    group('password', () {
      test('should return error for empty password', () {
        expect(Validators.password(''), 'Password is required');
        expect(Validators.password(null), 'Password is required');
      });

      test('should return error for short password', () {
        expect(
          Validators.password('1234567'),
          'Password must be at least 8 characters',
        );
      });

      test('should return null for valid password', () {
        expect(Validators.password('password123'), null);
      });
    });

    group('strongPassword', () {
      test('should return error for password without uppercase', () {
        expect(
          Validators.strongPassword('password1!'),
          'Password must contain an uppercase letter',
        );
      });

      test('should return error for password without number', () {
        expect(
          Validators.strongPassword('Password!'),
          'Password must contain a number',
        );
      });

      test('should return error for password without special char', () {
        expect(
          Validators.strongPassword('Password1'),
          'Password must contain a special character',
        );
      });

      test('should return null for strong password', () {
        expect(Validators.strongPassword('Password1!'), null);
      });
    });

    group('phone', () {
      test('should return error for empty phone', () {
        expect(Validators.phone(''), 'Phone number is required');
      });

      test('should return error for invalid phone', () {
        expect(
          Validators.phone('123'),
          'Please enter a valid phone number',
        );
      });

      test('should return null for valid phone', () {
        expect(Validators.phone('+1234567890'), null);
        expect(Validators.phone('1234567890'), null);
      });
    });

    group('required', () {
      test('should return error for empty value', () {
        expect(Validators.required(''), 'This field is required');
        expect(Validators.required(null), 'This field is required');
        expect(Validators.required('   '), 'This field is required');
      });

      test('should return null for non-empty value', () {
        expect(Validators.required('value'), null);
      });

      test('should use custom field name', () {
        expect(Validators.required('', 'Username'), 'Username is required');
      });
    });

    group('minLength', () {
      test('should return error for short value', () {
        final validator = Validators.minLength(5);
        expect(validator('1234'), 'This field must be at least 5 characters');
      });

      test('should return null for valid length', () {
        final validator = Validators.minLength(5);
        expect(validator('12345'), null);
        expect(validator('123456'), null);
      });
    });

    group('url', () {
      test('should return null for empty url (optional)', () {
        expect(Validators.url(''), null);
        expect(Validators.url(null), null);
      });

      test('should return error for invalid url', () {
        expect(Validators.url('invalid'), 'Please enter a valid URL');
        expect(Validators.url('ftp://test.com'), 'Please enter a valid URL');
      });

      test('should return null for valid url', () {
        expect(Validators.url('https://example.com'), null);
        expect(Validators.url('http://test.org'), null);
      });
    });

    group('isValidEmail', () {
      test('should return true for valid emails', () {
        expect(Validators.isValidEmail('test@example.com'), true);
        expect(Validators.isValidEmail('user.name@domain.org'), true);
      });

      test('should return false for invalid emails', () {
        expect(Validators.isValidEmail('invalid'), false);
        expect(Validators.isValidEmail('test@'), false);
      });
    });

    group('compose', () {
      test('should run validators in order and return first error', () {
        final validator = Validators.compose([
          Validators.required,
          Validators.email,
        ]);

        expect(validator(''), 'This field is required');
        expect(validator('invalid'), 'Please enter a valid email');
        expect(validator('test@example.com'), null);
      });
    });
  });
}
