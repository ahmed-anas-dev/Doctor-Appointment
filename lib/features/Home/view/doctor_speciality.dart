import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/Home/viewmodel/home_cubit.dart';
import 'package:flutter_application_1/features/Home/viewmodel/home_state.dart';
import 'package:flutter_application_1/recommendation_doctor.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DoctorSpeciality extends StatelessWidget {
  final List doct = [
    {"img": ("y (1).png")},
    {"img": ("y (2).png")},
    {"img": ("y (3).png")},
    {"img": ("y (4).png")},
    {"img": ("e.png")},
    {"img": ("ee.png")},
    {"img": ("os.png")},
    {"img": ("z.png")},
    {"img": ("zz.png")},
    {"img": ("ee.png")},
    {"img": ("y (2).png")},
    {"img": ("y (3).png")},
  ];

  DoctorSpeciality({super.key});
  @override
  Widget build(BuildContext context) {
    final hei = MediaQuery.sizeOf(context).height;
    final wid = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: GestureDetector(
          onTap: () {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => RecommendationDoctor()));
          },
          child: Text("Doctor Speciality"),
        ),
      ),
      body: BlocConsumer<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading)
            return Center(child: CircularProgressIndicator());
          if (state is HomeLoaded) {
            return GridView.builder(
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 5,
                childAspectRatio: .9,
              ),
              itemCount: state.doctors.length > 12 ? 12 : state.doctors.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    CircleAvatar(
                      radius: 35,
                      child: Container(
                        decoration: BoxDecoration(color: Colors.grey[200]),
                        height: hei * .1,
                        width: wid * .20,
                        child: Image.asset(
                          "assets/images/${doct[index]["img"]}",
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(state.doctors[index].nam),
                  ],
                );
              },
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
    );
  }
}
