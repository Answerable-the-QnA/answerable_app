import 'package:flutter/material.dart';
import 'package:answerable/constants/constants.dart';
import 'package:answerable/constants/custom_button.dart';
import 'package:answerable/constants/custom_textfield.dart';
import 'package:answerable/functionalities/authentication.dart';

enum Option { register, login }

class AuthenticationScreen extends StatefulWidget {
  const AuthenticationScreen({Key? key}) : super(key: key);
  static const String id = '/auth';
  @override
  State<AuthenticationScreen> createState() => _AuthenticationScreenState();
}

class _AuthenticationScreenState extends State<AuthenticationScreen> {
  Option _option = Option.register;
  final _registerFormKey = GlobalKey<FormState>();
  final _loginFormKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final AuthenticationLogic _authenticationLogic = AuthenticationLogic();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }

  void signUp() {
    _authenticationLogic.registerUser(
      name: _nameController.text,
      email: _emailController.text,
      password: _passwordController.text,
      context: context,
    );
  }

  void signIn() {
    _authenticationLogic.loginUser(
      name: _nameController.text,
      email: _emailController.text,
      password: _passwordController.text,
      context: context,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: GlobalVariables.backgroundColor,
      appBar: AppBar(
        title: const Text('Welcome to Answerable !!!'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                SizedBox(
                  height: 200,
                  width: 200,
                  child: Image.asset(
                      'assets/images/appicon.png',
                  ),
                ),
                ListTile(
                  tileColor: _option == Option.register
                      ? GlobalVariables.greyBackgroundColor
                      : GlobalVariables.backgroundColor,
                  title: const Text(
                    'Create an Account.',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  leading: Radio(
                    activeColor: GlobalVariables.secondaryColor,
                    value: Option.register,
                    groupValue: _option,
                    onChanged: (Option? value) {
                      setState(() {
                        _option = value!;
                      });
                    },
                  ),
                ),
                if (_option == Option.register)
                  Container(
                    color: GlobalVariables.greyBackgroundColor,
                    padding: const EdgeInsets.all(10.0),
                    child: Form(
                      key: _registerFormKey,
                      child: Column(
                        children: [
                          CustomTextField(
                            controller: _nameController,
                            hintText: 'Name',
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          CustomTextField(
                            controller: _emailController,
                            hintText: 'Email',
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          CustomTextField(
                            controller: _passwordController,
                            hintText: 'Password',
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          CustomButton(
                            text: 'Sign Up',
                            onPressed: () {
                              if(_registerFormKey.currentState!.validate()){
                                signUp();
                                // Navigator.pushNamedAndRemoveUntil(context, HomeScreen.id, (route) => false);
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ListTile(
                  tileColor: _option == Option.login
                      ? GlobalVariables.greyBackgroundColor
                      : GlobalVariables.backgroundColor,
                  title: const Text(
                    'Have an Account, Sign In.',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  leading: Radio(
                    activeColor: GlobalVariables.secondaryColor,
                    value: Option.login,
                    groupValue: _option,
                    onChanged: (Option? value) {
                      setState(() {
                        _option = value!;
                      });
                    },
                  ),
                ),
                if (_option == Option.login)
                  Container(
                    color: GlobalVariables.greyBackgroundColor,
                    padding: const EdgeInsets.all(10.0),
                    child: Form(
                      key: _loginFormKey,
                      child: Column(
                        children: [
                          CustomTextField(
                            controller: _nameController,
                            hintText: 'Name',
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          CustomTextField(
                            controller: _emailController,
                            hintText: 'Email',
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          CustomTextField(
                            controller: _passwordController,
                            hintText: 'Password',
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          CustomButton(
                            text: 'Sign In',
                            onPressed: () {
                              if(_loginFormKey.currentState!.validate()){
                                signIn();
                                // Navigator.pushNamedAndRemoveUntil(context, HomeScreen.id, (route) => false);
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
