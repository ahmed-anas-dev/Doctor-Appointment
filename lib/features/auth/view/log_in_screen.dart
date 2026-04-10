import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/widgets/button_component.dart';
import 'package:flutter_application_1/core/widgets/field_component.dart';
import 'package:flutter_application_1/core/widgets/text_component.dart';
import 'package:flutter_application_1/features/Home/view/home_screen.dart';
import 'package:flutter_application_1/features/auth/view/sign_up_screen.dart';
import 'package:flutter_application_1/features/auth/viewmodel/auth_cubit.dart';
import 'package:flutter_application_1/features/auth/viewmodel/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LogInScreen extends StatefulWidget {
  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  GlobalKey<FormState> key = GlobalKey();

  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  bool islogg = false;
  @override
  Widget build(BuildContext context) {
    final hei = MediaQuery.sizeOf(context).height;
    final wid = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: BlocConsumer<AuthCubit, AuthState>(
          builder: (context, state) {
            if (state is AuthLoading)
              return Center(child: CircularProgressIndicator());
            return SingleChildScrollView(
              child: Form(
                key: key,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextComponent(
                      text: "Welcome Back",
                      size: 24,
                      color: Color.fromRGBO(36, 124, 255, 1),
                      weight: FontWeight.w700,
                    ),
                    SizedBox(height: 15),
                    TextComponent(
                      text:
                          "We're excited to have you back, can't wait to\n see what you've been up to since you last\n logged in.",
                      size: 14,
                      color: Color.fromRGBO(117, 117, 117, 1),
                      weight: FontWeight.w400,
                    ),
                    SizedBox(height: 20),
                    FieldComponent(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Email is required";
                        } else if (value.length <= 5) {
                          return "Email is lessthan 5";
                        }
                        return null;
                      },
                      hint: "Email",
                      controller: emailcontroller,
                    ),
                    SizedBox(height: 10),
                    FieldComponent(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password is required";
                        } else if (value.length <= 5) {
                          return "Password is lessthan 5";
                        }
                        return null;
                      },

                      isPassword: true,
                      hint: "Password",
                      controller: passwordcontroller,
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Checkbox(
                          value: islogg,
                          onChanged: (s) {
                            setState(() {
                              islogg = s!;
                            });
                          },
                        ),
                        SizedBox(width: 5),
                        Text(
                          "Remember me",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: Color.fromRGBO(158, 158, 158, 1),
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Forgot Password?",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: Color.fromRGBO(36, 124, 255, 1),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),

                    GestureDetector(
                      onTap: () {
                        if (key.currentState!.validate()) {
                          context.read<AuthCubit>().Login(
                            emailcontroller.text,
                            passwordcontroller.text,
                          );
                        }
                      },
                      child: ButtonComponent("Login"),
                    ),
                    SizedBox(height: 35),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Container(
                          height: 1,
                          width: wid * .3,
                          color: Color.fromRGBO(224, 224, 224, 1),
                        ),
                        Text(
                          "Or Sign in with",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: Color.fromRGBO(158, 158, 158, 1),
                          ),
                        ),
                        Container(
                          height: 1,
                          width: wid * .3,
                          color: Color.fromRGBO(224, 224, 224, 1),
                        ),
                      ],
                    ),
                    SizedBox(height: 40),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("assets/images/Login alternative (1).png"),
                        SizedBox(width: 25),
                        Image.asset("assets/images/Login alternative (2).png"),
                        SizedBox(width: 25),
                        Image.asset("assets/images/Login alternative.png"),
                      ],
                    ),
                    SizedBox(height: hei * .04),
                    Center(
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: "By logging, You agree to our ",
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w400,
                                color: Color.fromRGBO(158, 158, 158, 1),
                              ),
                            ),
                            TextSpan(
                              text: "Terms & Congitions ",
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Color.fromRGBO(36, 36, 36, 1),
                              ),
                            ),
                            TextSpan(
                              text: "and\n",
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w400,
                                color: Color.fromRGBO(158, 158, 158, 1),
                              ),
                            ),
                            TextSpan(
                              text: "                           PrivacyPolicy",
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Color.fromRGBO(36, 36, 36, 1),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: hei * .06),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => BlocProvider.value(
                              value: context.read<AuthCubit>(),
                              child: SignUpScreen(),
                            ),
                          ),
                        );
                      },
                      child: Center(
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: "Already have an account Yet?",
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Color.fromRGBO(36, 36, 36, 1),
                                ),
                              ),
                              TextSpan(
                                text: " Sign Up",
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Color.fromRGBO(36, 124, 255, 1),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
          listener: (context, state) {
            if (state is AuthSuccess) {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => HomeScreen()),
              );
            } else if (state is AuthError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  duration: Duration(seconds: 3),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
