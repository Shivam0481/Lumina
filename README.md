# ExpenceTracker (SwiftUI)

This repository contains SwiftUI source files for an iOS expense tracker UI.

## How to run in Xcode

1. Create a new **iOS > App** project in Xcode named `ExpenceTracker`.
2. Delete the default `ContentView.swift` and `YourApp.swift` files.
3. Add the files from `ExpenceTracker/Sources/App/` into the Xcode project.
4. Drag `ExpenceTracker/Resources/Assets.xcassets` into the Xcode project (ensure "Copy items if needed" is checked).
5. Ensure the deployment target is iOS 16+ (Charts framework used in `InsightsView`).
6. Build and run.

## Notes
- The UI uses custom colors (`Cream`, `Mist`, `Blush`) defined in Assets.
- The `ExpenseStore` includes sample data for previews/testing.
