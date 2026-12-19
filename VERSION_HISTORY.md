# Version History (Do Not Reuse)

This file records version numbers/builds that have already been used or reserved for Grocery Glide.
**Do not reuse** any version code or release version listed here.

## Android (Google Play) — used

| Version name | Version code (`+code`) | Play status | Notes |
|---|---:|---|---|
| 1.0.0 | 1 | Uploaded/released on Play Console | App bundle (as recorded in Play Console: 17 Sept 2026). |
| 1.0.3 | 4 | Uploaded/released on Play Console | App bundle (as recorded in Play Console: 28 Sept 2026). |

## Android — reserved for next upload

| Version name | Version code (`+code`) | Status | Notes |
|---|---:|---|---|
| 1.0.4 | 5 | Reserved / planned for next Play upload | Current `pubspec.yaml` version. Do not reuse. |

### Android rules
- Never reuse a Play **version code** (the number after `+`).
- Bump the version code for every new Play upload.
- Keep `pubspec.yaml` `version:` aligned with the next intended Android release.

## iOS — no public release yet

No iOS App Store/TestFlight release has been published.

### Reserved/used iOS tag numbers (deleted, do not reuse)

These git tags were created during sideload/CI prep and later deleted because no iOS release was made. Treat these tag/version numbers as **reserved** to avoid confusion:

- `ios-v0.1.0` (deleted)
- `ios-v0.1.1` (deleted)
- `ios-v0.1.2` (deleted)
- `ios-v0.1.3` (deleted)

### iOS rules
- Do not reuse deleted `ios-v*` tag numbers.
- For the first real iOS release, pick a new, unused tag/version (and record it here).

## Current source version

- `pubspec.yaml`: `1.0.4+5`
