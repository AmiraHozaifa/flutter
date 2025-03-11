
import 'package:poc_app/models/user_model.dart';

abstract class LoginState {
  LoginState();
}

// Form States
class FormIsValid extends LoginState {}
class FormIsInvalid extends LoginState {}

// Page State
class LoadingState extends LoginState {}

// API Response

class RequestSuccess extends LoginState {
  final LoginResponse response;

  RequestSuccess(this.response);
}

class RequestError extends LoginState {
  final String errorMsg;

  RequestError(this.errorMsg);
}
