abstract class LoginEvent {
 LoginEvent();
}

class ValidateForm extends LoginEvent {
  final bool emailState;
  final bool pinState;

 ValidateForm({required this.emailState, required this.pinState});
}

class LoginUser extends LoginEvent {
  final String email;
  final String pin;

  LoginUser({required this.email, required this.pin});
}