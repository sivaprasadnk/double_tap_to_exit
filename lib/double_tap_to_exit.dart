library double_tap_to_exit;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class DoubleTapToExit extends StatefulWidget {
  const DoubleTapToExit({
    super.key,
    required this.child,
    this.snackBar,
  });

  final Widget child;
  final SnackBar? snackBar;

  @override
  State<DoubleTapToExit> createState() => _DoubleTapToExitState();
}

class _DoubleTapToExitState extends State<DoubleTapToExit> {
  DateTime? _lastBackPressTime;

  bool _shouldExit() {
    final now = DateTime.now();
    final lastBackPressTime = _lastBackPressTime;
    if (lastBackPressTime == null ||
        now.difference(lastBackPressTime) > const Duration(seconds: 2)) {
      _lastBackPressTime = now;
      ScaffoldMessenger.of(context).showSnackBar(
        widget.snackBar ??
            const SnackBar(content: Text('Tap again to exit!')),
      );
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<Object?>(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (!didPop && _shouldExit()) {
          SystemNavigator.pop();
        }
      },
      child: widget.child,
    );
  }
}
