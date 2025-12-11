
import 'package:exam_git_project/screens/home_screen.dart';
import 'package:exam_git_project/screens/onbooarding/onboarding1.dart';
import 'package:exam_git_project/screens/registration/log_in.dart';
import 'package:exam_git_project/screens/registration/sign_up.dart';
import 'package:exam_git_project/screens/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case "/splash":
        return MaterialPageRoute(builder: (context) => SplashScreen());
         case "/log_in":
        return MaterialPageRoute(builder: (context) => LogInScreen());
         case "/home":
        return MaterialPageRoute(builder: (context) => HomeScreen());
           case "/onboarding":
        return MaterialPageRoute(builder: (context) => OnboardingPage());
           case "/sign_up":
        return MaterialPageRoute(builder: (context) => SignUpScreen());
        
       
      default:
        return MaterialPageRoute(
          builder: (context) => Center(child: Text('No such kind of page')),
        );
    }
  }
}