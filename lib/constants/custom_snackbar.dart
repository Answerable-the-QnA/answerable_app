import 'package:flutter/material.dart';

void showSnackbar(BuildContext context, String text) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(text),
      elevation: 10.0,
      padding: const EdgeInsets.all(15.0),
    ),
  );
}
