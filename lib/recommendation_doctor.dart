import 'package:flutter/material.dart';
import 'package:flutter_application_1/aboutme_doctor.dart';
import 'package:flutter_application_1/core/widgets/textdoc_component.dart';
import 'package:flutter_application_1/features/Home/viewmodel/home_cubit.dart';
import 'package:flutter_application_1/features/Home/viewmodel/home_state.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class RecommendationDoctor extends StatelessWidget {
  final List showDoct = [
    {"image": "2.png"},
    {"image": "3.png"},
    {"image": "4.png"},
    {"image": "anas.png"},
    {"image": "2.png"},
    {"image": "3.png"},
    {"image": "4.png"},
    {"image": "anas.png"},
  ];

  final TextEditingController controller = TextEditingController();
  RecommendationDoctor({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 30),
            child: Icon(Icons.linear_scale_sharp),
          ),
        ],
        centerTitle: true,
        title: Text(
          "Recommendation Doctor",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color.fromRGBO(36, 36, 36, 1),
          ),
        ),
      ),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: TextFormField(
                    onChanged: (value) {
                      context.read<HomeCubit>().search(value);
                    },
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: "search",
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.search,
                              size: 40,
                              color: Color.fromRGBO(194, 194, 194, 1),
                            ),
                          ],
                        ),
                      ),
                      fillColor: Color.fromRGBO(245, 245, 245, 1),
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),

                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: BlocConsumer<HomeCubit, HomeState>(
              builder: (context, state) {
                if (state is HomeLoading)
                  return Center(child: CircularProgressIndicator());
                if (state is HomeLoaded) {
                  if (state.doctors.isEmpty) {
                    return Center(
                      child: Text(
                        "No results found",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  }
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        //SizedBox(height: 10),

                        //SizedBox(height: 20),
                        Expanded(
                          child: ListView.builder(
                            itemCount: state.doctors.length > 8
                                ? 8
                                : state.doctors.length,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => AboutmeDoctor(
                                        nam: state.doctors[index].nam,
                                        name: state.doctors[index].name,
                                        des: state.doctors[index].des,
                                        endtime: state.doctors[index].endtime,
                                        phone: state.doctors[index].phone,
                                        price: state.doctors[index].price,
                                        starttime: state.doctors[index].strtime,
                                      ),
                                    ),
                                  );
                                },
                                child: Container(
                                  margin: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Color.fromRGBO(255, 255, 255, 1),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/${showDoct[index]["image"]}",
                                        ),
                                        //.network(state.doctors[index].photo),
                                        SizedBox(width: 15),
                                        Column(
                                          children: [
                                            SizedBox(height: 20),
                                            Text(
                                              state.doctors[index].name,
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w700,
                                                color: Color.fromRGBO(
                                                  36,
                                                  36,
                                                  36,
                                                  1,
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            TextdocComponent(),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return SizedBox();
              },
              listener: (context, state) {
                if (state is HomeError) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("error")));
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
