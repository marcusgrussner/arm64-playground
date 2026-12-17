# Starter validation

This record describes the scaffold validation, not the student's diagnostic or module completion.

- Architecture: arm64
- macOS: 27.2.1
- Xcode: 27.2 (27B52)
- Apple Swift: 6.4.2
- Apple Clang: 21.0.0
- macOS SDK: 27.2

| Check | Result |
| --- | --- |
| Build | Passed |
| Setup tests | 2 passed |
| Full exercise suite | Intentionally failed: 6 unfinished exercise tests; setup tests passed |

The workspace prevented SwiftPM from applying its nested manifest sandbox. For this local scaffold validation only, the build and test were run with SwiftPM's `--disable-sandbox` option inside the restricted execution workspace. The normal learner commands remain `swift build` and `swift test`. No external packages were installed, and no system security setting was changed.

No experiment solution, benchmark, student answer, or module completion is claimed.
