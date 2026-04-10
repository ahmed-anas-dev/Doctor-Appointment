import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/widgets/button_component.dart';
import 'package:flutter_application_1/core/widgets/text_component.dart';
import 'package:flutter_application_1/features/auth/view/log_in_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hei = MediaQuery.of(context).size.height;
    final wid = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 20),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/images/Frame.png", height: hei * 0.05),
                    SizedBox(width: 10),
                    Image.asset("assets/images/Docdoc.png", height: hei * 0.03),
                  ],
                ),
              ),
              SizedBox(height: hei * 0.03),
              Stack(
                //  alignment: AlignmentGeometry.center,
                children: [
                  Image.asset(
                    "assets/images/Group.png",
                    width: wid * 1,
                    fit: BoxFit.fill,
                    height: hei * .5,
                  ),
                  Center(
                    child: Image.asset(
                      "assets/images/Image.png",
                      height: hei * .5,
                      width: wid * .6,
                    ),
                  ),
                  Positioned(
                    top: hei * .45,
                    left: wid * .25,
                    child: Center(
                      child: Text(
                        "Best Doctor",
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                          color: Color.fromRGBO(36, 124, 255, 1),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              Text(
                "Appointment App",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  color: Color.fromRGBO(36, 124, 255, 1),
                ),
              ),
              SizedBox(height: hei * .03),

              TextComponent(
                text:
                    "Manage and schedule all of your medical appointments easily\n with Docdoc to get a new experience.",
                size: 10,
                color: Color.fromRGBO(117, 117, 117, 1),
                weight: FontWeight.w400,
              ),
              SizedBox(height: hei * .04),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => LogInScreen()),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: ButtonComponent("Get Started"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
