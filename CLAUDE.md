# wristbits

Little Apple Watch bits and pieces without a proper home. Purr project: `WRIST`.

## Decisions

- **Watch-only**, watchOS 26, Swift, SwiftUI, WidgetKit. XcodeGen: `watch/project.yml` is the source; the `.xcodeproj` and Info.plists are generated and not committed.
- **One app, one widget extension.** A new complication is a new file in `watch/Widgets/`, added to the bundle in `WristbitsWidgets.swift`.
- **Installed from Xcode, not TestFlight**, whose builds expire after 90 days. No AWS and no deployment tracker.
- **Legibility without glasses is the point.** Text is as large as fits, bold SF Rounded, in `Color.wristbitsBlue` on black.
- Complications can't change the face's own time: its typeface is Apple's and its colour is the face's setting. `widgetAccentable()` makes the date follow that colour on tinted faces.
- Dates are always English and `dd/mm`, the time always 24-hour, regardless of region.

## Repository layout

- `watch/App/`: the app
- `watch/Widgets/`: the complications
- `watch/WristbitsKit/`: shared Swift package and tests
- `docs/`: logo and architecture diagram

## Testing

- `cd watch/WristbitsKit && swift test` (runs on macOS; 70% coverage minimum). `BigDateViewTests` fails if any date would be clipped by the circular slot.
- `cd watch && xcodegen generate && xcodebuild -project Wristbits.xcodeproj -scheme Wristbits -destination 'generic/platform=watchOS Simulator' CODE_SIGNING_ALLOWED=NO build`
- How it looks on a real face can only be judged on a wrist.

## Architecture diagrams

Source: `docs/architecture/wristbits.drawio`; SVG auto-regenerated on commit by `.githooks/pre-commit`. After cloning: `git config core.hooksPath .githooks`.
