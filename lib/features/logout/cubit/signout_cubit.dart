import 'package:dio/dio.dart';
import 'package:flutter_application_1/core/helpers/api_helpers.dart';
import 'package:flutter_application_1/core/helpers/local_storage.dart';
import 'package:flutter_application_1/features/logout/state/signout_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignoutCubit extends Cubit<SignoutState> {
  final ApiService api;
  SignoutCubit(this.api) : super(SignoutInitial());
 Future< void> Signout() async {
    emit(SignoutLoading());
    try {
      // String? tt=await LocalStorage.getData("token", String);
      final res = await api.post(
        "/auth/logout",
        options: Options(
          headers: {
            "Authorization":
                "Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL3ZjYXJlLmludGVncmF0aW9uMjUuY29tL2FwaS9hdXRoL2xvZ2luIiwiaWF0IjoxNzc1Nzc4MDA2LCJleHAiOjE3NzU4NjQ0MDYsIm5iZiI6MTc3NTc3ODAwNiwianRpIjoidWNvM3M5bTVMWUY0cWp3WCIsInN1YiI6IjYzNjAiLCJwcnYiOiIyM2JkNWM4OTQ5ZjYwMGFkYjM5ZTcwMWM0MDA4NzJkYjdhNTk3NmY3In0.RTvBu28qosumtc1oeBSZMQXFjaWv4XU04Lym_1SXnNQ",
            "Accept": "application/json",
          },
        ),
      );
      if (res.statusCode == 200) {
        await LocalStorage.removedata("token");
      }
      emit(SignoutSucees());
    } catch (e) {
      emit(SignoutError(mesaage: "ارجو تسجيل الدخول"));
    }
  }
}
