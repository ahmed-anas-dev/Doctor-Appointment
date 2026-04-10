import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helpers/api_helpers.dart';
import 'package:flutter_application_1/core/helpers/local_storage.dart';

import 'package:flutter_application_1/features/Home/viewmodel/home_cubit.dart';
import 'package:flutter_application_1/features/auth/viewmodel/auth_cubit.dart';
import 'package:flutter_application_1/features/logout/cubit/signout_cubit.dart';
import 'package:flutter_application_1/splash_screen.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:month_year_picker/month_year_picker.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  String? loog = await LocalStorage.getData("email", String); //
  runApp(MyApp(isLogged: loog != null));
}

class MyApp extends StatelessWidget {
  final bool isLogged;
  const MyApp({super.key, required this.isLogged});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit(ApiService())),
        BlocProvider(create: (context) => HomeCubit(ApiService())..getData()),
        BlocProvider(create: (context) => SignoutCubit(ApiService())),
      ],
      child: MaterialApp(
        localizationsDelegates: [MonthYearPickerLocalizations.delegate],
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
      ),
    );
  }
}
