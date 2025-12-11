import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:exam_git_project/color/app_colors.dart';
import 'package:exam_git_project/cubit/auth/auth_cubit.dart';
import 'package:exam_git_project/cubit/home_cubit.dart';
import 'package:exam_git_project/router/app_router.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  await GetStorage.init();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(create: (context) => AuthCubit()),
        BlocProvider<HomeCubit>(create: (context) => HomeCubit()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey();
  bool isBottomSheetOpen = false;

  void initState() {
    super.initState();
    Connectivity().onConnectivityChanged.listen((status) {
      print("isbottom sheet open: $isBottomSheetOpen");
      if (status.contains(ConnectivityResult.none)) {
        isBottomSheetOpen = false;
        showModalBottomSheet(
          isDismissible: false,
          context: _navigatorKey.currentContext!,
          builder: (context) {
            isBottomSheetOpen = true;
            return Container(
              height: 400,
              color: Colors.white,
              width: double.infinity,
              child: Center(child: Text("No Internet Connection")),
            );
          },
        );
      } else {
        if (isBottomSheetOpen == true) {
          Navigator.pop(_navigatorKey.currentContext!);
          isBottomSheetOpen = false;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: _navigatorKey,
      debugShowCheckedModeBanner: false,
      title: 'Exam Project',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.green),
      ),
      initialRoute: "/splash",
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
