import 'package:flutter_application_1/features/Home/model/home_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<HomeModel> doctors;
  HomeLoaded({required this.doctors});
}

class HomeError extends HomeState {
  String message;
  HomeError({required this.message});
}
