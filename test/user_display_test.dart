import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_glide/services/user_display.dart';

void main() {
  group('UserDisplay.initial', () {
    // The reported crash: Profile & Settings threw
    // "RangeError (end): Invalid value: Only valid value is 0: 1" for accounts
    // created in the Firebase Console with no display name. Firebase sends that
    // as an empty string, and `''.substring(0, 1)` throws. The `?.` fallback to
    // the email never ran, because ?? only catches null and the throw happens
    // while evaluating the left-hand side.
    test('an empty display name falls back to the email initial', () {
      expect(UserDisplay.initial('', 'groceryglide.review@gmail.com'), 'G');
    });

    test('a null display name falls back to the email initial', () {
      expect(UserDisplay.initial(null, 'someone@example.com'), 'S');
    });

    test('a named account uses the name', () {
      expect(UserDisplay.initial('Ibrahim', 'ib@example.com'), 'I');
    });

    test('a single character name is handled', () {
      expect(UserDisplay.initial('X', 'other@example.com'), 'X');
    });

    test('both empty falls back rather than throwing', () {
      expect(UserDisplay.initial('', ''), 'U');
    });

    test('both null falls back', () {
      expect(UserDisplay.initial(null, null), 'U');
    });

    test('a whitespace-only name is treated as absent', () {
      expect(UserDisplay.initial('   ', 'someone@example.com'), 'S');
    });

    test('leading and trailing whitespace is trimmed', () {
      expect(UserDisplay.initial('  ibrahim  ', 'x@example.com'), 'I');
    });

    test(
      'an emoji-leading name yields one intact rune, not half a surrogate',
      () {
        expect(
          UserDisplay.initial('\u{1F600}brahim', 'x@example.com'),
          '\u{1F600}',
        );
      },
    );

    test('a name beginning with a combining mark does not throw', () {
      expect(UserDisplay.initial('e\u0301lan', 'x@example.com'), 'E');
    });

    test('the fallback is configurable', () {
      expect(UserDisplay.initial('', '', fallback: '?'), '?');
    });
  });

  group('UserDisplay.name', () {
    test('prefers the display name', () {
      expect(UserDisplay.name('Ibrahim', 'ib@example.com'), 'Ibrahim');
    });

    test(
      'an empty display name shows the email instead of blanking the title',
      () {
        expect(
          UserDisplay.name('', 'review@example.com'),
          'review@example.com',
        );
      },
    );

    test('a null display name shows the email', () {
      expect(
        UserDisplay.name(null, 'review@example.com'),
        'review@example.com',
      );
    });

    test('both empty falls back', () {
      expect(UserDisplay.name('', ''), 'User');
    });

    test('both null falls back', () {
      expect(UserDisplay.name(null, null), 'User');
    });

    test('a whitespace-only display name does not render as blank', () {
      expect(
        UserDisplay.name('   ', 'review@example.com'),
        'review@example.com',
      );
    });

    test('the fallback is configurable', () {
      expect(UserDisplay.name('', '', fallback: 'Guest'), 'Guest');
    });
  });
}
