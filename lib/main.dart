import 'package:answerable/screens/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screens/authentication_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'routes.dart';
import 'constants/constants.dart';
import 'package:page_transition/page_transition.dart';

void main() {
  runApp(
      // MultiProvider(
      //   providers: [
      //     ChangeNotifierProvider(
      //       create: (context) => UserProvider(),
      //     )
      //   ],
      //   child: const MyApp(),
      // ),
      const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // final AuthenticationLogic authenticationLogic = AuthenticationLogic();
  @override
  void initState() {
    // authenticationLogic.getUserData(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Answerable?',
      theme: ThemeData(
        colorScheme: const ColorScheme.light(
          primary: GlobalVariables.secondaryColor,
        ),
        appBarTheme: const AppBarTheme(
          iconTheme: IconThemeData(
            color: Colors.black,
          ),
        ),
      ),
      onGenerateRoute: (routeSettings) => generateRoute(routeSettings),
      home: AnimatedSplashScreen.withScreenFunction(
        splashTransition: SplashTransition.slideTransition,
        pageTransitionType: PageTransitionType.fade,
        splashIconSize: 200,
        splash: AnimatedTextKit(
            animatedTexts: [
              TypewriterAnimatedText(
                'Answerable?',
                textAlign: TextAlign.center,
                textStyle: const TextStyle(
                  color: GlobalVariables.secondaryColor,
                  fontSize: 40,
                ),
              ),
            ],
          ),
        backgroundColor: Colors.white,
        screenFunction: () async {
          SharedPreferences preferences = await SharedPreferences.getInstance();
          String? token = preferences.getString('token');
          if(token == null){
            return const AuthenticationScreen();
          }
          else {
            return const HomeScreen();
          }
          // if (Provider.of<UserProvider>(
          //   context,
          //   listen: false,
          // ).user.token.isNotEmpty) {
          //   if (Provider.of<UserProvider>(
          //         context,
          //         listen: false,
          //       ).user.type ==
          //       'user') {
          //     return const BottomBar();
          //   } else {
          //     return const AdminScreen();
          //   }
          // } else {
          //   return const AuthenticationScreen();
          // }

        },
      ),
    );
  }
}
