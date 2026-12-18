# Digital Clock — iPhone Home Screen Widget

A minimal native iOS digital clock widget built with SwiftUI and WidgetKit.

## Features
- Seven-segment digital numerals.
- Clear widget background using WidgetKit's system background API.
- Foreground colour follows the iOS light/dark appearance.
- Time formatting uses the device's current locale and time preferences.

## Important iOS limitations
- A third-party widget cannot inspect the wallpaper pixel by pixel. The clock follows the system colour scheme instead.
- WidgetKit controls refresh scheduling. The timeline requests minute-aligned refreshes, but iOS does not guarantee a visible update every minute or every second.
- Widget transparency and rendering can vary with iOS version and Home Screen appearance.

## Project files
- `App/DigitalClockApp.swift` — app entry point.
- `App/ContentView.swift` — short setup screen.
- `Widget/DigitalClockWidget.swift` — WidgetKit extension implementation.

## Build status
These are source files, not a signed IPA. An Xcode project and Widget Extension target must be configured, then the app must be built and signed for installation.
