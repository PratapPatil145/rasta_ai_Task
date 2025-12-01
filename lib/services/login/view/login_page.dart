
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../view/components/common_button.dart';
import '../../../view/utility/Utils.dart';
import '../../../view/utility/dynamic_view.dart';
import '../../../view/utility/loading_status.dart';
import '../../registration/ui/reg_page.dart';
import '../../course/ui/course_list_page.dart';
import '../bloc/auth_bloc.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  LoadingStatus status = LoadingStatus.initial;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          height: MediaQuery.of(context).size.height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.bottomRight,
              transform: const GradientRotation(7),
              colors: <Color>[Colors.blue.shade100, Colors.yellow.shade300],
            ),
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 40),
                Expanded(
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 20),

                            Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "Sign In To",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                  ),
                                ),
                                Text(
                                  " Rasta AI Task",
                                  style: TextStyle(
                                    fontSize: 26,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            InkWell(
                              onTap: () {},
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    " by Pratap",
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 20.0),

                            SizedBox(height: 26),
                            const SizedBox(height: 20),
                            TextFormField(
                              controller: _emailController,
                              decoration: const InputDecoration(
                                labelText: 'Email',
                                prefixIcon: Icon(Icons.email),
                                border: OutlineInputBorder(),
                              ),
                              keyboardType: TextInputType.emailAddress,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Email is required';
                                }
                                final emailRegex = RegExp(
                                  r'^[^@]+@[^@]+\.[^@]+',
                                );
                                if (!emailRegex.hasMatch(value)) {
                                  return 'Enter a valid email';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: true,
                              decoration: const InputDecoration(
                                labelText: 'Password',
                                prefixIcon: Icon(Icons.lock),
                                border: OutlineInputBorder(),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Password is required';
                                }
                                if (value.length < 6) {
                                  return 'Password must be at least 6 characters';
                                }
                                return null;
                              },
                            ),

                            SizedBox(height: 60),
                            BlocListener<AuthBloc, AuthState>(
                              listener: (context, state) => state.maybeWhen(
                                loading: (l) => status = l,
                                failure: (l, failure) {
                                  failure.maybeWhen(
                                    anotherFailure: (errorMsg) =>
                                        Utils.showToast(errorMsg),
                                    orElse: () {},
                                  );
                                  return status = l;
                                },
                                success: (l, LoginModel) {
                                  status = l;
                                  return Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => WillPopScope(
                                        onWillPop: () async => false,
                                        child: CourseMainList(),
                                      ),
                                    ),
                                  );
                                },
                                orElse: () => null,
                              ),
                              child: BlocBuilder<AuthBloc, AuthState>(
                                builder: (context, state) => CommonButton(
                                  onPressed: () {
                                    DynamicView.showProgress(
                                      "Loading Please Wait..",
                                      context,
                                    );
                                    print("login button taped---------");
                                    if (_formKey.currentState?.validate() ??
                                        false) {
                                      if (_emailController.text
                                              .trim()
                                              .isNotEmpty &&
                                          _passwordController.text
                                              .trim()
                                              .isNotEmpty) {
                                        try {
                                          BlocProvider.of<AuthBloc>(
                                            context,
                                          ).add(
                                            AuthEvent.signIn(
                                              userName: _emailController.text,
                                              password:
                                                  _passwordController.text,
                                            ),
                                          );
                                        } catch (e) {
                                          print(e);
                                        }
                                      }
                                    }

                                    DynamicView.dismissProgress();
                                  },
                                  label: "Continue",
                                  buttonRadius: 25,
                                  buttonColor: Color(0xff864912),
                                ),
                              ),
                            ),

                            SizedBox(height: 30),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "New to Rasta AI Task",
                                  style: TextStyle(fontSize: 18),
                                ),
                                SizedBox(width: 04),
                                InkWell(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            RegistrationPage(),
                                      ),
                                    );
                                  },
                                  child: Row(
                                    children: [
                                      Text(
                                        "Get Started",
                                        style: TextStyle(
                                          fontSize: 18,
                                          color: Colors.blue,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      Icon(
                                        Icons.arrow_forward,
                                        color:
                                            // Constants.isDarkTheme
                                            //     ? RColors.white
                                            //     :
                                            Colors.blue,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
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
