import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/core/widgets/button_component.dart';
import 'package:flutter_application_1/core/widgets/field_component.dart';
import 'package:flutter_application_1/core/widgets/text_component.dart';
import 'package:flutter_application_1/features/Home/view/home_screen.dart';
import 'package:flutter_application_1/features/auth/viewmodel/auth_cubit.dart';
import 'package:flutter_application_1/features/auth/viewmodel/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpScreen extends StatefulWidget {
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController emailcontroller = TextEditingController();

  TextEditingController passwordcontroller = TextEditingController();

  TextEditingController phonecontroller = TextEditingController();

  TextEditingController namecontroller = TextEditingController();

  TextEditingController gendercontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> key = GlobalKey();
    final hei = MediaQuery.of(context).size.height;

    final wid = MediaQuery.of(context).size.width;
    return BlocConsumer<AuthCubit, AuthState>(
      builder: (context, state) {
        if (state is AuthLoading)
          return Center(child: CircularProgressIndicator());
        return SafeArea(
          child: Scaffold(
            resizeToAvoidBottomInset: true,
            body: GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
              },
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25),
                  child: Form(
                    key: key,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 5),
                        TextComponent(
                          text: "Create Account",
                          size: 24,
                          color: Color.fromRGBO(36, 124, 255, 1),
                          weight: FontWeight.w700,
                        ),
                        SizedBox(height: 15),
                        TextComponent(
                          text:
                              "Sign up now and start exploring all that our\n app has to offer. We're excited to welcome\n you to our community!",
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
                        TextFormField(
                          controller: phonecontroller,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],

                          decoration: InputDecoration(
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset("assets/images/FLAG.png"),
                                  Icon(Icons.arrow_drop_down),
                                ],
                              ),
                            ),

                            fillColor: Color.fromRGBO(253, 253, 253, 1),
                            filled: true,

                            hintText: "Your number",
                            hintStyle: TextStyle(
                              color: Color.fromRGBO(194, 194, 194, 1),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),

                            border: OutlineInputBorder(),

                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color.fromRGBO(253, 253, 253, 1),
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),

                        GestureDetector(
                          onTap: () {
                            if (key.currentState!.validate()) {
                              context.read<AuthCubit>().signUp(
                                email: emailcontroller.text,
                                password: passwordcontroller.text,
                                phone: phonecontroller.text,
                                name: namecontroller.text,
                                gender: gendercontroller.text,
                              );
                            }
                          },
                          child: ButtonComponent("Create Account"),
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
                        GestureDetector(
                          onTap: () {},
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/Login alternative (1).png",
                              ),
                              SizedBox(width: 25),
                              Image.asset(
                                "assets/images/Login alternative.png",
                              ),

                              SizedBox(width: 25),
                              Image.asset(
                                "assets/images/Login alternative (2).png",
                              ),
                            ],
                          ),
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
                                  text:
                                      "                           PrivacyPolicy",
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
                        Center(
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
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
      listener: (context, state) {
        if (state is AuthSuccess) {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => HomeScreen()));
        } else if (state is AuthError) {
          //  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("write email and password"),duration: Duration(seconds: 3),));
        }
      },
    );
  }
}
