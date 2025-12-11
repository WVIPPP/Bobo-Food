import 'package:exam_git_project/cubit/auth/auth_cubit.dart';
import 'package:exam_git_project/cubit/auth/auth_state.dart';
import 'package:exam_git_project/gen/assets.gen.dart';
import 'package:exam_git_project/screens/home_screen.dart';
import 'package:exam_git_project/screens/onbooarding/onboarding1.dart';
import 'package:exam_git_project/screens/registration/log_in.dart';
import 'package:exam_git_project/screens/registration/sign_up.dart';
import 'package:exam_git_project/service/get_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void checkLogin() async {
    final email = await StorageService.getInfo('email');
    if (email != null) {
      Navigator.pushNamedAndRemoveUntil(context, "/home", (_) => false);
    } else {
      Navigator.pushNamedAndRemoveUntil(context, "/splash", (_) => false);
    }
  }

  @override
  void initState() {
    
    super.initState();
    checkLogin();
  }

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnboardingPage()),
      );
    });
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        print("Xolat Ozgardi: $state");
      },
      child: Scaffold(
        body: Container(
          height: double.infinity,
          width: double.infinity,
          color: Colors.grey[200],
          child: Image.asset(Assets.images.splash.path, fit: BoxFit.cover),
        ),
      ),
    );
  }
}
