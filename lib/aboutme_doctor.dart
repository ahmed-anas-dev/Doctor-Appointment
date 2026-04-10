import 'package:cherry_toast/cherry_toast.dart';
import 'package:cherry_toast/resources/arrays.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/appointment.dart';
import 'package:flutter_application_1/core/widgets/button_component.dart';
import 'package:flutter_application_1/core/widgets/recev_component.dart';
import 'package:month_year_picker/month_year_picker.dart';

class AboutmeDoctor extends StatefulWidget {
  final String phone;
  final int price;
  final String des;
  final String starttime;
  final String endtime;
  final String name;
  final String nam;
  AboutmeDoctor({
    required this.name,
    required this.des,
    required this.endtime,
    required this.phone,
    required this.price,
    required this.starttime,
    required this.nam,
  });

  @override
  State<AboutmeDoctor> createState() => _AboutmeDoctorState();
}

class _AboutmeDoctorState extends State<AboutmeDoctor>
    with SingleTickerProviderStateMixin {
  TimeOfDay select = TimeOfDay(hour: 14, minute: 00);
  DateTime? sle;
  int se = 1;
  TextEditingController controller = TextEditingController();

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  Future<void> selcetTime(BuildContext context) async {
    final TimeOfDay? tim = await showTimePicker(
      context: context,
      initialTime: select,
    );
    if (tim != null && tim != select) {
      setState(() {
        select = tim;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //resizeToAvoidBottomInset: true,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          widget.name,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color.fromRGBO(36, 36, 36, 1),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Icon(Icons.linear_scale_sharp),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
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
                    SizedBox(height: 10),
                    Text("General | RSUD Gatot Subroto"),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.yellow),
                        SizedBox(width: 5),
                        Text("4.8 (4.279 reviews)"),
                      ],
                    ),
                  ],
                ),
                Spacer(),
                Icon(
                  Icons.message_outlined,
                  color: Color.fromRGBO(36, 124, 255, 1),
                ),
              ],
            ),
            TabBar(
              controller: _tabController,
              tabs: [
                Tab(text: "About"),
                Tab(text: "Location"),
                Tab(text: "Reviews"),
              ],
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20),
                      Text(
                        "About me",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color.fromRGBO(17, 34, 17, 1),
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        widget.des,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(117, 117, 117, 1),
                        ),
                      ),
                      SizedBox(height: 25),
                      Text(
                        "Working Time",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color.fromRGBO(36, 36, 36, 1),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "${widget.starttime} -- ${widget.endtime}",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(117, 117, 117, 1),
                        ),
                      ),
                      SizedBox(height: 25),
                      Text(
                        "phone",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color.fromRGBO(36, 36, 36, 1),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        widget.phone,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(117, 117, 117, 1),
                        ),
                      ),
                      SizedBox(height: 25),
                      Text(
                        "Pengalaman Praktik",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color.fromRGBO(36, 36, 36, 1),
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Pengalaman Praktik",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color.fromRGBO(36, 36, 36, 1),
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Price : ${widget.price}\$",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(111, 111, 111, 1),
                        ),
                      ),
                      SizedBox(height: 30),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                              isScrollControlled: true,
                              context: context,
                              builder: (context) {
                                return StatefulBuilder(
                                  builder: (context, StateSetter set) {
                                    return Container(
                                      width: double.infinity,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(height: 35),
                                            Center(
                                              child: Text(
                                                " ${widget.name}",
                                                style: TextStyle(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            SingleChildScrollView(
                                              scrollDirection: Axis.horizontal,
                                              child: Row(
                                                children: [
                                                  RecevComponent(
                                                    text1: "sat",
                                                    text2: "1",
                                                    isSelected: se == 1,
                                                    ontap: () {
                                                      set(() {
                                                        se = 1;
                                                      });
                                                    },
                                                  ),
                                                  RecevComponent(
                                                    text1: "sun",
                                                    text2: "2",
                                                    isSelected: se == 2,
                                                    ontap: () {
                                                      set(() {
                                                        se = 2;
                                                      });
                                                    },
                                                  ),
                                                  RecevComponent(
                                                    text1: "mon",
                                                    text2: "3",
                                                    isSelected: se == 3,
                                                    ontap: () {
                                                      set(() {
                                                        se = 3;
                                                      });
                                                    },
                                                  ),
                                                  RecevComponent(
                                                    text1: "thr",
                                                    text2: "4",
                                                    isSelected: se == 4,
                                                    ontap: () {
                                                      set(() {
                                                        se = 4;
                                                      });
                                                    },
                                                  ),
                                                  RecevComponent(
                                                    text1: "tus",
                                                    text2: "5",
                                                    isSelected: se == 5,
                                                    ontap: () {
                                                      set(() {
                                                        se = 5;
                                                      });
                                                    },
                                                  ),
                                                  RecevComponent(
                                                    text1: "wed",
                                                    text2: "6",
                                                    isSelected: se == 6,
                                                    ontap: () {
                                                      set(() {
                                                        se = 6;
                                                      });
                                                    },
                                                  ),
                                                  RecevComponent(
                                                    text1: "fri",
                                                    text2: "7",
                                                    isSelected: se == 7,
                                                    ontap: () {
                                                      set(() {
                                                        se = 7;
                                                      });
                                                    },
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Text("Select time"),
                                            Row(
                                              children: [
                                                Icon(Icons.edit),

                                                GestureDetector(
                                                  onTap: () async {
                                                    final DateTime? selected =
                                                        await showMonthYearPicker(
                                                          context: context,
                                                          initialDate:
                                                              sle ??
                                                              DateTime.now(),
                                                          firstDate: DateTime(
                                                            2020,
                                                          ),
                                                          lastDate: DateTime(
                                                            2027,
                                                          ),
                                                        );
                                                    if (selected != null) {
                                                      setState(() {
                                                        set(() {});
                                                        sle = selected;
                                                      });
                                                    }
                                                  },
                                                  child: Text(
                                                    "$se/${sle?.month}/${sle?.year}",
                                                    style: TextStyle(
                                                      fontSize: 20,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text("Change time :"),
                                                SizedBox(width: 20),
                                                GestureDetector(
                                                  onTap: () async {
                                                    await selcetTime(context);
                                                    set(() {});
                                                  },
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color: Colors.grey,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
                                                    ),
                                                    alignment: Alignment.center,
                                                    width: 80,
                                                    height: 70,
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                            8.0,
                                                          ),
                                                      child: Text(
                                                        select.format(context),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Text(
                                              "Notes (Optional)",
                                              style: TextStyle(fontSize: 20),
                                            ),
                                            TextFormField(
                                              controller: controller,

                                              maxLines: 5,
                                              minLines: 3,
                                              decoration: InputDecoration(
                                                hintText:
                                                    "Add any notes for the doct",
                                                border: OutlineInputBorder(),
                                              ),
                                            ),
                                            SizedBox(height: 20),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 20,
                                                  ),
                                              child: GestureDetector(
                                                onTap: () {
                                                  CherryToast.success(
                                                    toastPosition:
                                                        Position.bottom,
                                                    // animationDuration: Duration(microseconds: 1000,),
                                                    autoDismiss: true,
                                                    title: Text(
                                                      "اكتمل الحجز والميعاد بنجاح",
                                                      style: TextStyle(
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                  ).show(context);
                                                  Navigator.of(context).push(
                                                    MaterialPageRoute(
                                                      builder: (_) => Appointment(
                                                        name: widget.name,
                                                        nam: widget.nam,
                                                        date:
                                                            "$se/${sle?.month}/${sle?.year}",
                                                        hour: select.format(
                                                          context,
                                                        ),
                                                        notes:
                                                            "${controller.text}",
                                                      ),
                                                    ),
                                                  );
                                                },
                                                child: ButtonComponent(
                                                  "Book Appointment",
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            );
                          },
                          child: ButtonComponent("Make An Appointment"),
                        ),
                      ),
                    ],
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20),
                      Text(
                        "Practice Place",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color.fromRGBO(36, 36, 36, 1),
                        ),
                      ),
                      SizedBox(height: 15),
                      Text(
                        "Cairo,Egypt",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(117, 117, 117, 1),
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Location Map",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color.fromRGBO(36, 36, 36, 1),
                        ),
                      ),
                      SizedBox(height: 10),
                      Image.asset("assets/images/Map.png"),
                      SizedBox(height: 30),
                      ButtonComponent("Make An Appointment"),
                    ],
                  ),
                  SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(height: 10),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              "assets/images/Rectangle 3.png",
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                            SizedBox(width: 5),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 10),
                                  Text(
                                    "Robert Fox",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Color.fromRGBO(36, 36, 36, 1),
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Icon(Icons.star, color: Colors.yellow),
                                      SizedBox(width: 5),
                                      Icon(Icons.star, color: Colors.yellow),
                                      SizedBox(width: 5),

                                      Icon(Icons.star, color: Colors.yellow),
                                      SizedBox(width: 5),

                                      Icon(Icons.star, color: Colors.yellow),
                                      SizedBox(width: 5),

                                      Icon(Icons.star, color: Colors.yellow),
                                    ],
                                  ),
                                  SizedBox(height: 15),
                                  Text(
                                    "As someone who lives in a remote area with limited access to healthcare, this telemedicine app has been a game changer for me. I can easily schedule virtual appointments with doctors and get the care I need without having to travel long distances.",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: Color.fromRGBO(117, 117, 117, 1),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              "today",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: Color.fromRGBO(158, 158, 158, 1),
                              ),
                            ),
                          ],
                        ),

                        //SizedBox(height: 20,),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset("assets/images/Rectangle.png"),
                            SizedBox(width: 5),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 10),
                                  Text(
                                    "Jane Cooper",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Color.fromRGBO(36, 36, 36, 1),
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.star, color: Colors.yellow),
                                      SizedBox(width: 5),
                                      Icon(Icons.star, color: Colors.yellow),
                                      SizedBox(width: 5),

                                      Icon(Icons.star, color: Colors.yellow),
                                      SizedBox(width: 5),

                                      Icon(Icons.star, color: Colors.yellow),
                                      SizedBox(width: 5),

                                      Icon(Icons.star, color: Colors.yellow),
                                    ],
                                  ),
                                  SizedBox(height: 10),
                                  Text(
                                    "I was initially skeptical about using a\n telemedicine app but this app has exceeded\n my expectations. The doctors are highly\n qualified and provide excellent care.",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: Color.fromRGBO(117, 117, 117, 1),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              "today",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: Color.fromRGBO(158, 158, 158, 1),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Image.asset("assets/images/Rectangle 318.png"),
                            SizedBox(width: 5),
                            Expanded(
                              child: Column(
                                // mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(height: 20),
                                  Text(
                                    "Jakobe Jone",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Color.fromRGBO(36, 36, 36, 1),
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Icon(Icons.star, color: Colors.yellow),
                                      SizedBox(width: 5),
                                      Icon(Icons.star, color: Colors.yellow),
                                      SizedBox(width: 5),

                                      Icon(Icons.star, color: Colors.yellow),
                                      SizedBox(width: 5),

                                      Icon(Icons.star, color: Colors.yellow),
                                      SizedBox(width: 5),

                                      Icon(Icons.star, color: Colors.yellow),
                                    ],
                                  ),
                                  SizedBox(height: 15),
                                ],
                              ),
                            ),
                            Text(
                              "today",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: Color.fromRGBO(158, 158, 158, 1),
                              ),
                            ),
                          ],
                        ),
                        ButtonComponent("Make An Appointment"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
