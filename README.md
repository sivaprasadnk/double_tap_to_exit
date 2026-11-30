# DoubleTapToExit

Add double-tapping the back button to exit an app. This package targets Flutter 3.50+ and uses the standalone `material_ui` package introduced by Flutter's decoupled design package migration.

## Getting started

Add the package to your `pubspec.yaml`:

```yaml
dependencies:
  double_tap_to_exit: ^1.0.3
  material_ui: ^1.11.1
```

Import the package and standalone Material UI library:

```dart
import 'package:double_tap_to_exit/double_tap_to_exit.dart';
import 'package:material_ui/material_ui.dart';
```

Wrap your `Scaffold` with `DoubleTapToExit`. The optional `snackBar` must be a `material_ui` `SnackBar`:

```dart
DoubleTapToExit(
  snackBar: SnackBar(content: Text('Tap again to exit!')),
  child: Scaffold(
    appBar: AppBar(title: const Text('Home')),
  ),
)
```
