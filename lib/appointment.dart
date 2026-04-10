// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/widgets/button_component.dart';
import 'package:flutter_application_1/features/auth/view/log_in_screen.dart';
import 'package:flutter_application_1/features/logout/cubit/signout_cubit.dart';
import 'package:flutter_application_1/features/logout/state/signout_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Appointment extends StatefulWidget {
  final String name;
  final String nam;
  final String date;
  final String hour;
  final String notes;

  Appointment({
    Key? key,
    required this.name,
    required this.nam,
    required this.date,
    required this.hour,
    required this.notes,
  }) : super(key: key);

  @override
  State<Appointment> createState() => _AppointmentState();
}

class _AppointmentState extends State<Appointment> {
  @override
  Widget build(BuildContext context) {
    final hei = MediaQuery.of(context).size.height;
    final wid = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "My Appointment",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset("assets/images/Imagee.png"),
                SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10),
                    Text(
                      widget.name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color.fromRGBO(36, 36, 36, 1),
                      ),
                    ),
                    SizedBox(height: 1),
                    Text(widget.nam),

                    Text("General | RSUD Gatot Subroto"),
                    SizedBox(height: 10),
                  ],
                ),
                Spacer(),
                Icon(
                  Icons.message_outlined,
                  color: Color.fromRGBO(36, 124, 255, 1),
                ),
              ],
            ),
            SizedBox(height: 15),
            Container(
              alignment: Alignment.center,
              width: wid * .4,
              height: hei * .08,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.grey,
              ),
              child: Text(
                "date: ${widget.date} ",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 15),
            Container(
              alignment: Alignment.center,
              width: wid * .4,
              height: hei * .08,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.grey,
              ),
              child: Text(
                "hour: ${widget.hour} ",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 15),
            Container(
              alignment: Alignment.center,
              width: wid * .4,
              height: hei * 0.08,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.grey,
              ),
              child: Text(
                "Notes : ${widget.notes} ",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            BlocConsumer<SignoutCubit, SignoutState>(
              builder: (context, state) {
                if (state is SignoutLoading)
                  return Center(child: CircularProgressIndicator());
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 70,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      context.read<SignoutCubit>().Signout();
                    },
                    child: ButtonComponent("Sign Out"),
                  ),
                );
              },
              listener: (context, state) {
                if (state is SignoutSucees) {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => LogInScreen()),
                  );
                } else if (state is SignoutError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("error${state.mesaage}")),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
  //Text("hour: ${widget.hour}"),
    //        Text("Notes  : ${widget.notes}"),
