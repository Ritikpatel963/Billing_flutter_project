import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Central keyboard shortcut definitions for Master screens per POS rules.
abstract final class MasterShortcuts {
  static const SingleActivator lookup = SingleActivator(LogicalKeyboardKey.f2);
  static const SingleActivator add = SingleActivator(LogicalKeyboardKey.f5);
  static const SingleActivator edit = SingleActivator(LogicalKeyboardKey.f6);
  static const SingleActivator delete = SingleActivator(LogicalKeyboardKey.f7);
  static const SingleActivator cancel = SingleActivator(LogicalKeyboardKey.f8);
  static const SingleActivator save = SingleActivator(LogicalKeyboardKey.f12);
  static const SingleActivator exit =
      SingleActivator(LogicalKeyboardKey.escape);
}
