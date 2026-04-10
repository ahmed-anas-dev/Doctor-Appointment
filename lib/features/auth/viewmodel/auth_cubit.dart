import 'package:flutter_application_1/core/helpers/api_helpers.dart';
import 'package:flutter_application_1/core/helpers/local_storage.dart';
import 'package:flutter_application_1/features/auth/model/user_model.dart';
import 'package:flutter_application_1/features/auth/viewmodel/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  final ApiService api;
  AuthCubit(this.api) : super(AuthInitial());
  bool isseleted = true;
  Future<void> Login(String email, String password) async {
    emit(AuthLoading());
    try {
      final response = await api.post(
        "/auth/login",
        data: {"email": email, "password": password},
      );

      if (response.statusCode == 200) {
        final UserModel user = UserModel.fromJson(response.data["data"]);
        LocalStorage.saveData("email", email);
        LocalStorage.saveData(
          "token",
          response.data["token"],
        ); //بخزن البيانات علي الجهاز
        print(response.data);
        emit(AuthSuccess(user: user));
      } else {
        emit(AuthError("Please enter your email and password"));
      }
    } catch (e) {
      emit(AuthError("error$e"));
    }
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String phone,
    required String name,
    required String gender,
  }) async {
    emit(AuthLoading());
    try {
      final response = await api.post(
        "/auth/register",
        data: {
          "email": email,
          "password": password,
          "password_confirmation": password,
          "name": name,
          "gender": gender,
          "phone": phone,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final UserModel user = UserModel.fromJson(response.data["data"]);
        LocalStorage.saveData("email", email);
        emit(AuthSuccess(user: user));
      } else {
        emit(AuthError("Error"));
      }
    } catch (e) {
      emit(AuthError("Error: $e"));
    }
  }

  void togglePassword() {
    isseleted = !isseleted;
    emit(Isselect(isSelected: isseleted));
  }
}
