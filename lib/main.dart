import 'package:Rasta_AI/services/login/bloc/auth_bloc.dart';
import 'package:Rasta_AI/services/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'api/service_locator.dart';

Future<void> main() async {
  await configureDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return
    // MultiBlocProvider(
    // providers: [BlocProvider<AuthBloc>(create: (context) => AuthBloc())],
    // child:
    MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: SplashScreen(),
      // ),
    );
  }
}
