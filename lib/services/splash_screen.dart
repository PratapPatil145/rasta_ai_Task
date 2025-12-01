import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../view/utility/constants.dart';
import 'login/view/login_page.dart';
import 'course/ui/course_list_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late Animation<double> _animation;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    controllerDefine();
    init();
  }

  controllerDefine() {
    _controller = AnimationController(duration: Duration(seconds: 2), vsync: this);

    _animation = Tween<double>(begin: 0, end: 3).animate(_controller);

    _controller.forward();
  }

  init() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    bool loginDone = pref.getBool(SharedKeys.login) ?? false;
    // Future.delayed(Duration(seconds: 2), () {
    //   Navigator.push(
    //     context,
    //     MaterialPageRoute(
    //       builder: (context) => loginDone ? CourseMainList() : LoginPage(),
    //     ),
    //   );
    // });

    Future.delayed(Duration(seconds: 2), () {
      Navigator.push(context, MaterialPageRoute(builder: (context) => CourseMainList()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FadeTransition(opacity: _animation, child: Image.asset("assets/logo.jpg")),
      ),
    );
  }
}
