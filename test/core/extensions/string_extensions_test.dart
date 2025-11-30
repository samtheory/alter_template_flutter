import 'package:flutter_test/flutter_test.dart';

import 'package:alter_template_flutter/core/extensions/string_extensions.dart';

/// String Extensions Test Suite
/// 
/// Tests for string extension methods.
void main() {
  group('StringExtensions', () {
    group('capitalize', () {
      test('should capitalize first letter', () {
        expect('hello'.capitalize, 'Hello');
        expect('HELLO'.capitalize, 'HELLO');
        expect('hELLO'.capitalize, 'HELLO');
      });

      test('should handle empty string', () {
        expect(''.capitalize, '');
      });

      test('should handle single character', () {
        expect('a'.capitalize, 'A');
      });
    });

    group('titleCase', () {
      test('should capitalize each word', () {
        expect('hello world'.titleCase, 'Hello World');
        expect('the quick brown fox'.titleCase, 'The Quick Brown Fox');
      });

      test('should handle single word', () {
        expect('hello'.titleCase, 'Hello');
      });
    });

    group('isValidEmail', () {
      test('should return true for valid emails', () {
        expect('test@example.com'.isValidEmail, true);
        expect('user.name@domain.org'.isValidEmail, true);
      });

      test('should return false for invalid emails', () {
        expect('invalid'.isValidEmail, false);
        expect('test@'.isValidEmail, false);
        expect(''.isValidEmail, false);
      });
    });

    group('isValidPhone', () {
      test('should return true for valid phone numbers', () {
        expect('+1234567890'.isValidPhone, true);
        expect('1234567890'.isValidPhone, true);
      });

      test('should return false for invalid phone numbers', () {
        expect('123'.isValidPhone, false);
        expect(''.isValidPhone, false);
      });
    });

    group('truncate', () {
      test('should truncate long strings', () {
        expect('Hello World'.truncate(5), 'Hello...');
        expect('Hello World'.truncate(5, suffix: '…'), 'Hello…');
      });

      test('should not truncate short strings', () {
        expect('Hi'.truncate(10), 'Hi');
      });
    });

    group('toSnakeCase', () {
      test('should convert camelCase to snake_case', () {
        expect('helloWorld'.toSnakeCase, 'hello_world');
        expect('HelloWorld'.toSnakeCase, 'hello_world');
        expect('helloWorldTest'.toSnakeCase, 'hello_world_test');
      });
    });

    group('toCamelCase', () {
      test('should convert snake_case to camelCase', () {
        expect('hello_world'.toCamelCase, 'helloWorld');
        expect('hello_world_test'.toCamelCase, 'helloWorldTest');
      });
    });

    group('mask', () {
      test('should mask characters', () {
        expect('1234567890'.mask(visibleChars: 4), '******7890');
        expect('test@email.com'.mask(visibleChars: 3), '***********com');
      });
    });

    group('initials', () {
      test('should get initials from name', () {
        expect('John Doe'.initials, 'JD');
        expect('John'.initials, 'J');
        expect('John Michael Doe'.initials, 'JD');
      });

      test('should handle empty string', () {
        expect(''.initials, '');
      });
    });
  });
}
