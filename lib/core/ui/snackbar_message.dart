import 'package:flutter/material.dart';

/// *
/// Snackbar сообщение внизу экрана
void showMessage(String message, BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(message),
  ));
}
