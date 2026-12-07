import 'package:flutter/foundation.dart';

class AppUser {
  final String uid;
  final String? email;
  final String? displayName;
  final String? photoURL;
  final bool isAnonymous;
  final DateTime createdAt;
  final String accountType; // 'free' or 'premium'

  AppUser({
    required this.uid,
    this.email,
    this.displayName,
    this.photoURL,
    required this.isAnonymous,
    required this.createdAt,
    this.accountType = 'free',
  });

  // Create from Firebase User
  factory AppUser.fromFirebaseUser(dynamic firebaseUser) {
    // Firebase reports an absent display name as an empty string rather than
    // null. Left as-is, callers that read the first character of the name get
    // a RangeError on a zero-length string, and `?.` does not save them
    // because it only short-circuits on null. Normalise on read so "no name"
    // always means null, whatever the transport happened to deliver.
    final name = firebaseUser.displayName?.trim();

    // TODO: remove once the empty-field reproduction has been captured. Reports
    // that Profile & Settings failed only for some accounts, and the value has
    // to be logged here because normalising it below hides it everywhere else.
    // "raw" is what the transport actually delivered; "trimmed" is what the
    // model will store. An account with no name is expected to show
    // raw="" (empty) or raw=null, not raw="   ".
    debugPrint(
      '[AppUser] uid=${firebaseUser.uid} '
      'raw="${firebaseUser.displayName}" len=${firebaseUser.displayName?.length} '
      'trimmed="$name" email=${firebaseUser.email}',
    );

    return AppUser(
      uid: firebaseUser.uid,
      // Accounts created before emails were normalised can still hold mixed
      // case, so normalise on read to keep the displayed address consistent.
      email: firebaseUser.email?.toLowerCase(),
      displayName: (name == null || name.isEmpty) ? null : name,
      photoURL: firebaseUser.photoURL,
      isAnonymous: firebaseUser.isAnonymous,
      createdAt: firebaseUser.metadata.creationTime ?? DateTime.now(),
    );
  }

  // Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'displayName': displayName,
      'photoURL': photoURL,
      'isAnonymous': isAnonymous,
      'createdAt': createdAt.toIso8601String(),
      'accountType': accountType,
    };
  }

  // Create from JSON
  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      uid: json['uid'],
      email: json['email'],
      displayName: json['displayName'],
      photoURL: json['photoURL'],
      isAnonymous: json['isAnonymous'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      accountType: json['accountType'] ?? 'free',
    );
  }

  // Copy with method for updates
  AppUser copyWith({
    String? displayName,
    String? photoURL,
    String? accountType,
  }) {
    return AppUser(
      uid: uid,
      email: email,
      displayName: displayName ?? this.displayName,
      photoURL: photoURL ?? this.photoURL,
      isAnonymous: isAnonymous,
      createdAt: createdAt,
      accountType: accountType ?? this.accountType,
    );
  }

  bool get isPremium => accountType == 'premium';
  bool get isFree => accountType == 'free';
}
