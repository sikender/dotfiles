---
trigger: glob
globs: "*.kt, *.kts, AndroidManifest.xml"
---
# Mobile (Android / KMP) Conventions
- Keep UI state unidirectional (immutable state + explicit events); avoid leaking Android Context into shared KMP modules.
- Verify unit tests via `./gradlew testDebugUnitTest` and real rendering via emulator/USB `adb` + `ui-verifier`.
