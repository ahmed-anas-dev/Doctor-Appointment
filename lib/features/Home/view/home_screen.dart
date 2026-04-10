import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/Home/view/doctor_speciality.dart';
import 'package:flutter_application_1/features/Home/viewmodel/home_cubit.dart';
import 'package:flutter_application_1/features/Home/viewmodel/home_state.dart';
import 'package:flutter_application_1/recommendation_doctor.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  final List docto = [
    {"image": "2.png"},
    {"image": "3.png"},
    {"image": "4.png"},
    {"image": "anas.png"},
    {"image": "2.png"},
    {"image": "3.png"},
    {"image": "4.png"},
    {"image": "anas.png"},
  ];
  final List doct = [
    {"img": ("y (1).png")},
    {"img": ("y (2).png")},
    {"img": ("y (3).png")},
    {"img": ("y (4).png")},
    {"img": ("y (1).png")},
    {"img": ("y (2).png")},
    {"img": ("y (3).png")},
    {"img": ("y (4).png")},
    {"img": ("y (1).png")},
    {"img": ("y (2).png")},
    {"img": ("y (3).png")},
    {"img": ("y (4).png")},
  ];

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hei = MediaQuery.sizeOf(context).height;
    final wid = MediaQuery.sizeOf(context).width;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: hei * .05),
                Row(
                  children: [
                    Text(
                      "Hi,Omar!",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color.fromRGBO(21, 21, 21, 1),
                      ),
                    ),
                    Spacer(),
                    Image.asset("assets/images/Alert.png"),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  "How Are You Today?",
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: Color.fromRGBO(97, 97, 97, 1),
                  ),
                ),
                SizedBox(height: 20),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      width: wid * .9,
                      height: hei * .25,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Text(
                              "Book and\nschedule with\nnearest doctor",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: Color.fromRGBO(255, 255, 255, 1),
                              ),
                            ),
                            SizedBox(height: 20),
                            ElevatedButton(
                              onPressed: () {},
                              child: Text(
                                "Find Nearby",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: Color.fromRGBO(36, 124, 255, 1),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: hei * .2,
                      top: -40,

                      child: Image.asset(
                        "assets/images/p.png",
                        fit: BoxFit.contain,
                        height: hei * .30,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Text(
                      "Doctor Speciality",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color.fromRGBO(36, 36, 36, 1),
                      ),
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => DoctorSpeciality()),
                        );
                      },
                      child: Text(
                        "See All",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(36, 124, 255, 1),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                BlocConsumer<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state is HomeLoading) {
                      return Center(child: CircularProgressIndicator());
                    }

                    if (state is HomeLoaded) {
                      return Column(
                        children: [
                          SizedBox(
                            height: hei * .12,
                            child: ListView.builder(
                              shrinkWrap: true,

                              scrollDirection: Axis.horizontal,
                              itemCount: state.doctors.length > 11
                                  ? 12
                                  : state.doctors.length,
                              itemBuilder: (context, index) {
                                return Column(
                                  children: [
                                    Container(
                                      margin: EdgeInsets.only(right: 30),
                                      height: 50,
                                      width: 50,
                                      decoration: BoxDecoration(
                                        color: Colors.grey,
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      child: Image.asset(
                                        "assets/images/${doct[index]["img"]}",
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Padding(
                                      padding: const EdgeInsets.only(right: 10),
                                      child: Text(state.doctors[index].nam),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                "Recommendation Doctor",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Color.fromRGBO(21, 21, 21, 1),
                                ),
                              ),
                              Spacer(),
                              GestureDetector(
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => RecommendationDoctor(),
                                    ),
                                  );
                                },
                                child: Text(
                                  "See All",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: Color.fromRGBO(36, 124, 255, 1),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          SingleChildScrollView(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              // width: wid,
                              height: hei * .3,
                              child: ListView.builder(
                                shrinkWrap: true,
                                itemCount: state.doctors.length > 8
                                    ? 8
                                    : state.doctors.length,
                                itemBuilder: (context, index) {
                                  return FittedBox(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.all(10),
                                          child: Image.asset(
                                            "assets/images/${docto[index]["image"]}",
                                            width: 120,
                                            height: 120,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: 30,
                                          ),
                                          child: Column(
                                            // mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Dr.${state.doctors[index].name}",
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              SizedBox(height: 10),
                                              Text(
                                                "Phone: ${state.doctors[index].phone}",
                                              ),
                                              Text(
                                                state.doctors[index].degree,
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      );
                    }

                    return SizedBox();
                  },
                  listener: (context, state) {
                    if (state is HomeError) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("error${state.message}")),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
