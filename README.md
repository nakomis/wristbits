# wristbits — Little Apple Watch bits and pieces without a proper home

<img src="docs/logo.png" alt="wristbits logo" width="200" align="right"/>

## Support

If you find this useful, please consider buying me a coffee:

[![Donate with PayPal](https://www.paypalobjects.com/en_GB/i/btn/btn_donate_SM.gif)](https://www.paypal.com/donate?hosted_button_id=Q3BESC73EWVNN&custom=wristbits)

## Table of Contents

<!-- toc -->

- [What's in it](#whats-in-it)
- [Architecture Diagram](#architecture-diagram)
- [Repository Layout](#repository-layout)
- [Installing on a watch](#installing-on-a-watch)
- [Testing](#testing)
- [Architecture Diagrams](#architecture-diagrams)
- [Support](#support)

<!-- tocstop -->

## What's in it

- **Big Date**: a circular complication showing the weekday above `dd/mm`, as large as the slot allows. It is meant for the X-Large face, to be readable without glasses.
- **The app**: `HH:MM` above the date, filling the width of the screen, in SF Rounded. Opening it also refreshes the complications.

Both are blue on black, always 24-hour and always `dd/mm`, whatever the watch's region.

## Architecture Diagram

![Architecture](docs/architecture/wristbits.svg)

## Repository Layout

| Path | Purpose |
|---|---|
| `watch/App/` | The watch-only app |
| `watch/Widgets/` | The widget extension: one file per complication |
| `watch/WristbitsKit/` | Swift package with the formatting and views they share, and the tests |
| `docs/` | Logo and architecture diagram |

## Installing on a watch

You need Xcode 26, [XcodeGen](https://github.com/yonaskolb/XcodeGen) and Developer Mode on the watch (Settings → Privacy & Security → Developer Mode).

```bash
cd watch
xcodegen generate
open Wristbits.xcodeproj
```

Pick your watch as the destination and press Run. If you aren't Martin, change `DEVELOPMENT_TEAM` and the bundle identifiers in `project.yml` first.

Then, on the watch, touch and hold the face, add **X-Large**, and choose **Wristbits → Big Date** as its complication. Pick a blue for the face to colour the time.

## Testing

```bash
cd watch/WristbitsKit && swift test
```

The tests render every date in a year and check that the circular slot clips none of them.

## Architecture Diagrams

`docs/architecture/wristbits.drawio` is the source for the diagram above.
The SVG is auto-regenerated on commit by the pre-commit hook in `.githooks/pre-commit`.

To activate the hook after cloning:

```bash
git config core.hooksPath .githooks
```

## Support

If you find this useful, please consider buying me a coffee:

[![Donate with PayPal](https://www.paypalobjects.com/en_GB/i/btn/btn_donate_SM.gif)](https://www.paypal.com/donate?hosted_button_id=Q3BESC73EWVNN&custom=wristbits)
