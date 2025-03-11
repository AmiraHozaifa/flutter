import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:poc_app/blocs/authentication/login_bloc/login_bloc.dart';
import 'package:poc_app/blocs/authentication/login_bloc/login_event.dart';
import 'package:poc_app/blocs/authentication/login_bloc/login_state.dart';
import 'package:poc_app/custom_ui/alfa_primary_btn.dart';
import 'package:poc_app/custom_ui/alfa_textfield.dart';
import 'package:poc_app/pages/biometric_login_page/biometric_request.dart';
import 'package:local_auth/local_auth.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final LocalAuthentication _auth = LocalAuthentication();

  bool emailIsValid = false;
  bool pinIsValud = false;

  final emailController = TextEditingController();
  final pinController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (_) => LoginBloc(),
        child: Form(
          key: formKey,
          child: BlocConsumer<LoginBloc, LoginState>(
            listener: (context, state) {
              if (state is RequestSuccess) {
                checkBiometricLoginRoute().then((route) {
                  if (!context.mounted) return;
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => route),
                  );
                });
              }

              if (state is RequestError) {
                showDialog(
                  context: context, 
                  builder: (BuildContext dialogContext) => AlertDialog(
                    title: const Text("Error"),
                    content: Text(state.errorMsg),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext),
                        child: const Text("OK"),
                      ),
                    ],
                  ),
                );
              }
            },
            builder: (context, state) {
              return Stack(
                children: [
                  Column(spacing: 16, children: [
                    TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        controller: emailController,
                        decoration:
                            getInputDecoration('Email', Colors.blueGrey),
                        validator: (value) {
                          if (!emailValidator(value)) {
                            return "Enter the correct format for Email";
                          } else {
                            return null;
                          }
                        },
                        onChanged: (value) {
                          emailIsValid = formKey.currentState!.validate() &&
                              value.isNotEmpty;
                          context.read<LoginBloc>().add(ValidateForm(
                              emailState: emailIsValid, pinState: pinIsValud));
                        }),
                    TextFormField(
                      keyboardType: TextInputType.numberWithOptions(),
                      controller: pinController,
                      obscureText: true,
                      decoration: getInputDecoration('PIN', Colors.blueGrey),
                      validator: (value) {
                        if (!pinValidator(value)) {
                          return "PIN is incorrect";
                        } else {
                          return null;
                        }
                      },
                      onChanged: (value) {
                        pinIsValud = formKey.currentState!.validate() &&
                            value.isNotEmpty;
                        context.read<LoginBloc>().add(ValidateForm(
                            emailState: emailIsValid, pinState: pinIsValud));
                      },
                    ),
                    AlfaPrimaryBtn(
                      btnText: 'Login',
                      onPressed: (state is FormIsInvalid)
                          ? null
                          : () {
                              context.read<LoginBloc>().add(LoginUser(
                                  email: emailController.text,
                                  pin: pinController.text));
                            },
                    )
                  ]),
                  if (state is LoadingState) ...[
                    Positioned(
                        child: Container(
                      width: 24,
                      height: 24,
                      padding: const EdgeInsets.all(2.0),
                      child: const CircularProgressIndicator(
                        backgroundColor: Colors.grey,
                        color: Colors.blue,
                        strokeWidth: 3,
                      ),
                    )),
                  ],
                ],
              );
            },
          ),
        ));
  }

  Future<Widget> checkBiometricLoginRoute() async {
    bool canCheckBiometrics = await _auth.canCheckBiometrics;

    if (canCheckBiometrics) {
      return BiometricRequestPage();
    } else {
      return Placeholder();
    }
  }

  bool emailValidator(String? text) {
    if (text?.isEmpty ?? true) {
      return true;
    }

    if ((text?.contains('@') ?? false) && (text?.contains('.com') ?? false)) {
      return true;
    } else {
      return false;
    }
  }

  bool pinValidator(String? text) {
    if (text?.isEmpty ?? true) {
      return true;
    }

    if ((text?.length == 6) && _isNumeric(text ?? '')) {
      return true;
    } else {
      return false;
    }
  }

  bool _isNumeric(String str) {
    final numericRegex = RegExp(r'^[0-9]+$');
    return numericRegex.hasMatch(str);
  }

  Widget buildTextField(Color borderColor, String errorMsg, String placeholder,
      bool protected, ValueChanged<String> onTextChanged) {
    return AlfaTextField(
        borderColor: borderColor,
        errorMsg: errorMsg,
        placeholder: placeholder,
        onTextChanged: onTextChanged,
        protected: protected);
  }

  InputDecoration getInputDecoration(String placeholder, Color borderColor) {
    return InputDecoration(
      hintText: placeholder,
      filled: true,
      fillColor: Colors.grey[100], // Faint grey background
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Colors.transparent, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Colors.transparent, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: borderColor, width: 1),
      ),
    );
  }
}
