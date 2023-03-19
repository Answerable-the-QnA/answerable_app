import 'package:answerable/functionalities/edit_arguments.dart';
import 'package:answerable/functionalities/question_arguments.dart';
import 'package:answerable/screens/ask_question.dart';
import 'package:answerable/screens/createkb.dart';
import 'package:answerable/screens/editkb.dart';
import 'package:answerable/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'screens/authentication_screen.dart';

Route<dynamic> generateRoute(RouteSettings routeSettings) {
  switch (routeSettings.name) {
    case AuthenticationScreen.id:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const AuthenticationScreen(),
      );
    case HomeScreen.id:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const HomeScreen(),
      );
    case CreateKnowledgeBase.id:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const CreateKnowledgeBase(),
      );
    case EditKnowledgeBase.id:
      var arguments = routeSettings.arguments as EditArguments;
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => EditKnowledgeBase(
          arguments: arguments,
        ),
      );
    case AskQuestion.id:
      var arguments = routeSettings.arguments as QuestionArguments;
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => AskQuestion(
          questionArguments: arguments,
        ),
      );
    default:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const Scaffold(
          body: Center(
            child: Text('Error 404 : Screen Not Found!!!'),
          ),
        ),
      );
  }
}
