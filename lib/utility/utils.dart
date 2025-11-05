import 'package:flutter/material.dart';

class Utils {
  Utils._();

  /// Close keyboard
  static void closeKeyboard() {
    FocusManager.instance.primaryFocus?.unfocus();
  }
}