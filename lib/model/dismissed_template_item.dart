import 'package:isar_community/isar.dart';

part 'dismissed_template_item.g.dart';

/// Remembers that the user deleted a template item from one specific month.
///
/// A month is repopulated from the master template on every launch, which used
/// to undo deletions immediately. Recording the removal is what lets that
/// repopulation tell "this template entry is new since the month was seeded"
/// apart from "the user does not want this one here".
///
/// Deliberately a separate collection rather than a flag on GroceryItem: a flag
/// would have to be filtered out of every read and every total, and a single
/// missed filter would put phantom rows into the cost figures. With the records
/// kept apart, nothing that displays, searches or sums a month changes at all.
@Collection()
class DismissedTemplateItem {
  DismissedTemplateItem();

  Id id = Isar.autoIncrement;

  /// Firebase account this record belongs to, matching GroceryItem.ownerUid.
  @Index()
  String ownerUid = '';

  /// Month the item was removed from, in the same `yyyy-MM` form items use.
  @Index()
  String monthKey = '';

  /// The item's name reduced by the same case- and whitespace-insensitive rule
  /// the repopulation compares with, so a removal is found again regardless of
  /// the capitalisation either side happened to use.
  @Index()
  String itemNameKey = '';

  late DateTime createdAt;
}
