import 'package:firebase_auth/firebase_auth.dart';

sealed class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final bool hasSeenWelcome;
  final User user;
  LoginSuccess(this.user, this.hasSeenWelcome);
}

class LoginFailure extends LoginState {
  final String error;
  LoginFailure(this.error);
}
