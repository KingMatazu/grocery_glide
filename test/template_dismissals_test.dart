import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_glide/services/grocery_service.dart';

/// A month is repopulated from the master template on every launch, and that
/// pass used to put back anything the user had deleted from the month. These
/// pin down the rule that decides what may be added back: a template entry is
/// wanted only when the month does not already hold it and the user has not
/// dismissed it.
///
/// Static and pure, so this runs without Isar the same way the scoping tests
/// do.
void main() {
  Set<String> missing({
    required List<String> template,
    List<String> existing = const [],
    List<String> dismissed = const [],
  }) => GroceryService.templateNamesMissingFrom(
    templateNames: template,
    existingNames: existing,
    dismissedNames: dismissed,
  );

  group('first seed of a month', () {
    test('takes the whole template', () {
      expect(missing(template: ['Milk', 'Eggs', 'Bread']), {
        'milk',
        'eggs',
        'bread',
      });
    });

    test('an empty template adds nothing', () {
      expect(missing(template: const []), isEmpty);
    });
  });

  group('the reported bug: a deleted item coming back', () {
    test('a dismissed entry is not added again', () {
      expect(
        missing(
          template: ['Milk', 'Eggs', 'Bread'],
          existing: ['Milk', 'Bread'],
          dismissed: ['Eggs'],
        ),
        isEmpty,
      );
    });

    test('the dismissal only suppresses its own month entry', () {
      // Deleting from October must not stop Coffee reaching October, and must
      // not leak into November either way.
      expect(
        missing(
          template: ['Milk', 'Coffee'],
          existing: ['Milk'],
          dismissed: ['eggs'],
        ),
        {'coffee'},
      );
    });

    test('every entry dismissed leaves the month empty', () {
      // This is the delete-everything case: the month must stay empty rather
      // than be refilled from the template on the next launch.
      expect(
        missing(template: ['Milk', 'Eggs'], dismissed: ['Milk', 'Eggs']),
        isEmpty,
      );
    });
  });

  group('entries genuinely new to the template', () {
    test('still propagate into a populated month', () {
      expect(
        missing(
          template: ['Milk', 'Eggs', 'Bread', 'Coffee'],
          existing: ['Milk', 'Eggs', 'Bread'],
        ),
        {'coffee'},
      );
    });

    test('propagate alongside a dismissal without disturbing it', () {
      expect(
        missing(
          template: ['Milk', 'Coffee'],
          existing: ['Milk'],
          dismissed: ['eggs'],
        ),
        contains('coffee'),
      );
    });
  });

  group('entries the month already holds', () {
    test('are not added a second time', () {
      expect(missing(template: ['Milk'], existing: ['Milk']), isEmpty);
    });
  });

  group('name matching', () {
    test('ignores capitalisation', () {
      expect(missing(template: ['MILK'], dismissed: ['milk']), isEmpty);
      expect(missing(template: ['Milk'], existing: ['mILk']), isEmpty);
    });

    test('ignores surrounding whitespace', () {
      expect(missing(template: ['  Milk '], dismissed: ['Milk']), isEmpty);
      expect(missing(template: ['Milk'], existing: [' Milk']), isEmpty);
    });

    test('a whitespace-only name collapses to the empty key', () {
      // A name with no visible characters is "no name", so it keys the same as
      // any other nameless entry rather than as a distinct item.
      expect(missing(template: ['   ']), {''});
      expect(missing(template: ['   '], dismissed: ['']), isEmpty);
      expect(missing(template: ['Milk'], dismissed: ['   ']), {'milk'});
    });

    test('collapses repeated template entries into one', () {
      expect(missing(template: ['Milk', 'milk', ' MILK ']), {'milk'});
    });

    test('returns keys, not the names as written', () {
      expect(missing(template: ['Whole  Milk']), {'whole  milk'});
    });
  });
}
