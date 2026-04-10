import 'package:dio/dio.dart';
import 'package:flutter_application_1/core/helpers/api_helpers.dart';
import 'package:flutter_application_1/features/Home/model/home_model.dart';
import 'package:flutter_application_1/features/Home/viewmodel/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  final ApiService api;
  HomeCubit(this.api) : super(HomeInitial());

  void getData() async {
    print("object");
    emit(HomeLoading());
    try {
      final Response response = await api.get(
        url: "/specialization/index",
        options: Options(
          headers: {
            "Authorization":
                "Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL3ZjYXJlLmludGVncmF0aW9uMjUuY29tL2FwaS9hdXRoL2xvZ2luIiwiaWF0IjoxNzc1Nzc4MDA2LCJleHAiOjE3NzU4NjQ0MDYsIm5iZiI6MTc3NTc3ODAwNiwianRpIjoidWNvM3M5bTVMWUY0cWp3WCIsInN1YiI6IjYzNjAiLCJwcnYiOiIyM2JkNWM4OTQ5ZjYwMGFkYjM5ZTcwMWM0MDA4NzJkYjdhNTk3NmY3In0.RTvBu28qosumtc1oeBSZMQXFjaWv4XU04Lym_1SXnNQ",

            "Accept": "application/json",
          },
        ),
      );
      print(response.statusCode);
      print(response.data);

      if (response.statusCode == 200) {
        List<HomeModel> doctors = [];

        for (var category in response.data["data"]) {
          for (var doc in category["doctors"]) {
            doctors.add(HomeModel.fromJson(doc));
          }
        }

        print("عدد الدكاترة: ${doctors.length}");
        emit(HomeLoaded(doctors: doctors));
      } else {
        emit(HomeError(message: "Error: ${response.statusCode}"));
      }
    } catch (e) {
      emit(HomeError(message: "$e"));
    }
  }

  void search(String name) async {
    if (name.isEmpty) {
      getData();
    }
    emit(HomeLoading());
    try {
      final Response res = await api.get(
        url: "/doctor/doctor-search?name=$name",
        options: Options(
          headers: {
            "Authorization":
                "Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL3ZjYXJlLmludGVncmF0aW9uMjUuY29tL2FwaS9hdXRoL2xvZ2luIiwiaWF0IjoxNzc1Nzc4MDA2LCJleHAiOjE3NzU4NjQ0MDYsIm5iZiI6MTc3NTc3ODAwNiwianRpIjoidWNvM3M5bTVMWUY0cWp3WCIsInN1YiI6IjYzNjAiLCJwcnYiOiIyM2JkNWM4OTQ5ZjYwMGFkYjM5ZTcwMWM0MDA4NzJkYjdhNTk3NmY3In0.RTvBu28qosumtc1oeBSZMQXFjaWv4XU04Lym_1SXnNQ",
            "Accept": "application/json",
          },
        ),
        Query: {"name": name},
      );
      List<HomeModel> doc = (res.data["data"] as List)
          .map((e) => HomeModel.fromJson(e))
          .toList();
      List<HomeModel> filter = doc.where((d) {
        return d.name.toLowerCase().startsWith(name.toLowerCase());
      }).toList();
      emit(HomeLoaded(doctors: filter));
    } catch (e) {
      print("${e}");
      emit(HomeError(message: "message$e"));
    }
  }
}
