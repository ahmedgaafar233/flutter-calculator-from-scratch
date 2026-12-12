# Flutter Calculator (futuristic glass design)

A calculator built from scratch with Flutter, for beginners. No packages, **no image or font files**: the glow, the glass and the animation are all drawn with code.

| Start | 12 + 3 = |
|---|---|
| ![start](docs/screenshot_start.png) | ![result](docs/screenshot_result.png) |

## What you will find

```
lib/
  main.dart                      the app entry
  core/design_tokens.dart        every color, size and text style in one place
  logic/calculator.dart          the brain: plain Dart, no Flutter
  logic/calculator_controller.dart   connects keys to the brain, tells the screen to redraw
  ui/calculator_page.dart        the screen
  ui/keypad.dart                 the keys layout (plain data)
  ui/keyboard_map.dart           real keyboard support on desktop
  ui/widgets/                    reusable widgets: AuroraBackground, GlassPanel, CalcKey, DisplayPanel
test/                            logic tests and widget tests
integration_test/demo_test.dart  drives the real app (used for the screenshots)
```

## Run it

You need [Flutter](https://docs.flutter.dev/get-started/install) (tested with 3.38.7).

```bash
flutter pub get
flutter run -d linux      # or windows, macos, chrome, or a connected phone
flutter test              # 10 tests
```

Desktop keyboard: digits, `+ - * /`, `Enter` for `=`, `Backspace`, `Esc` for `AC`.

## Good to know (honest notes)
- Operations are applied from left to right like a basic pocket calculator: `2 + 3 × 4 = 20` (not 14). A test documents this.
- Tested on Linux desktop. It is the same code for Android, iOS, web and Windows/macOS, but those were **not** tested here.
- No license file was added yet: add the one you prefer before others reuse the code.

Made for the lesson "Build a Flutter calculator from scratch".
