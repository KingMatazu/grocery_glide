/// Resolves the strings used to describe a signed-in account.
///
/// Firebase reports a missing `displayName` as an empty string rather than
/// null, so a console-created account with no name arrives as `''`. Reading
/// it with `?.` is not enough: `?.` short-circuits on null, but `''.substring`
/// still throws a `RangeError`. Centralising the lookup here keeps each call
/// site from having to rediscover that.
class UserDisplay {
  const UserDisplay._();

  /// The name to show for an account, preferring [displayName] over [email].
  static String name(
    String? displayName,
    String? email, {
    String fallback = 'User',
  }) {
    return _present(displayName) ?? _present(email) ?? fallback;
  }

  /// A single capitalised character for an avatar.
  ///
  /// Takes the first rune rather than the first code unit so a name opening
  /// with an emoji or any other astral character does not render as a broken
  /// surrogate half.
  static String initial(
    String? displayName,
    String? email, {
    String fallback = 'U',
  }) {
    final source = _present(displayName) ?? _present(email);
    if (source == null) return fallback;
    return String.fromCharCode(source.runes.first).toUpperCase();
  }

  /// Returns the trimmed value, or null when it carries no visible characters.
  ///
  /// Whitespace is treated as absent because a name of `'   '` would otherwise
  /// produce an avatar showing nothing at all.
  static String? _present(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}
