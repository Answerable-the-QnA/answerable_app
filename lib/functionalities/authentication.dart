import 'dart:convert';

import 'package:answerable/constants/constants.dart';
import 'package:answerable/constants/custom_snackbar.dart';
import 'package:answerable/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'package:answerable/screens/authentication_screen.dart';

class AuthenticationLogic {
  void registerUser(
      {required String name,
        required String email,
        required String password,
        required BuildContext context}) async {
    final navigator = Navigator.of(context);
    try {
      var user = {
        'email': email,
        'name': name,
        'password': password,
      };
      // print(user);
      http.Response response = await http.post(
        Uri.parse('$uri/users/create'),
        body: json.encode(user),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      if(response.statusCode == 200) {
        SharedPreferences preferences = await SharedPreferences.getInstance();
        await preferences.setString(
            'token', jsonDecode(response.body)['token']);
        await preferences.setString('userId', jsonDecode(response.body)['id']);

        navigator.pushNamedAndRemoveUntil(HomeScreen.id, (route) => false);
      }
    } catch (e) {
      showSnackbar(
        context,
        e.toString(),
      );
    }
  }

  void loginUser(
      { required String name,
        required String email,
        required String password,
        required BuildContext context}) async {
    final navigator = Navigator.of(context);
    try {
      http.Response response = await http.post(
        Uri.parse('$uri/users/login'),
        body: jsonEncode({
          "name": name,
          "email": email,
          "password": password,
        }),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      if(response.statusCode == 200) {
        SharedPreferences preferences = await SharedPreferences.getInstance();
        await preferences.setString(
            'token', jsonDecode(response.body)['token']);
        await preferences.setString('userId', jsonDecode(response.body)['id']);
        navigator.pushNamedAndRemoveUntil(HomeScreen.id, (route) => false);
      }
    } catch (e) {
      showSnackbar(
        context,
        e.toString(),
      );
    }
  }

  void logOut(BuildContext context) async {
    final navigator = Navigator.of(context);
    try {
      SharedPreferences sharedPreferences =
      await SharedPreferences.getInstance();
      await sharedPreferences.setString('x-auth-token', '');
      navigator.pushNamedAndRemoveUntil(
        AuthenticationScreen.id,
            (route) => false,
      );
    } catch (e) {
      showSnackbar(context, e.toString());
    }
  }
}
