import 'package:answerable/constants/constants.dart';
import 'package:flutter/material.dart';

void showSnackbar(BuildContext context, String text) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        text,
        style: const TextStyle(color: Colors.white),
      ),
      elevation: 10.0,
      backgroundColor: GlobalVariables.secondaryColor,
      padding: const EdgeInsets.all(15.0),
      behavior: SnackBarBehavior.floating,
    ),
  );
}
