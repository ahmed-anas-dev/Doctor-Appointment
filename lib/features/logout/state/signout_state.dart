class SignoutState {}

class SignoutInitial extends SignoutState {}

class SignoutLoading extends SignoutState {}

class SignoutSucees extends SignoutState {}

class SignoutError extends SignoutState {
  String mesaage;
  SignoutError({required this.mesaage});
}
