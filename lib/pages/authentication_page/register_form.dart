import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:poc_app/blocs/validation_blocs/confirm_pin_bloc/confirm_pin_bloc.dart';
import 'package:poc_app/blocs/validation_blocs/confirm_pin_bloc/confirm_pin_event.dart';
import 'package:poc_app/blocs/validation_blocs/confirm_pin_bloc/confirm_pin_state.dart';
import 'package:poc_app/blocs/validation_blocs/email_bloc/email_bloc.dart';
import 'package:poc_app/blocs/validation_blocs/email_bloc/email_event.dart';
import 'package:poc_app/blocs/validation_blocs/email_bloc/email_state.dart';
import 'package:poc_app/blocs/validation_blocs/pin_bloc/pin_bloc.dart';
import 'package:poc_app/blocs/validation_blocs/pin_bloc/pin_event.dart';
import 'package:poc_app/blocs/validation_blocs/pin_bloc/pin_state.dart';
import 'package:poc_app/custom_ui/alfa_textfield.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  String pin = '';

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => EmailBloc()),
          BlocProvider(create: (context) => PinBloc()),
          BlocProvider(create: (context) => ConfirmPinBloc()),
        ],
        child: Column(
          children: [
            BlocBuilder<EmailBloc, EmailState>(
              builder: (context, state) {
                return buildTextField(
                    state.borderColor,
                    state is EmailIsInvalid ? state.message : '',
                    state.placeholder,
                    false, (value) {
                  context.read<EmailBloc>().add(ValidateEmail(email: value));
                });
              },
            ),

            BlocBuilder<PinBloc, PinState>(builder: (context, state) {
              return buildTextField(
                  state.borderColor,
                  state is PinIsInvalid ? state.message : '',
                  state.placeholder,
                  true, (value) {
                context.read<PinBloc>().add(ValidatePIN(pin: value));
                pin = value;
              });
            }),

            BlocBuilder<ConfirmPinBloc, ConfirmPinState>(builder: (context, state) {
              return buildTextField(
                  state.borderColor,
                  state is PinConfirmIsInvalid ? state.message : '',
                  state.placeholder,
                  true, (value) {
                context.read<ConfirmPinBloc>().add(
                    ValidatePINConfirm(pinConfirm: value, pinToConfirm: pin));
              });
            }),

            Builder(builder: (context) {
              final isEmailValid = context.select<EmailBloc, bool>(
                (bloc) => bloc.state is EmailIsValid,
              );

              final isPinValid = context.select<PinBloc, bool>(
                (bloc) => bloc.state is PinIsValid,
              );

              final isPinConfirmValid = context.select<ConfirmPinBloc, bool>(
                (bloc) => bloc.state is PinConfirmIsValid,
              );

              return FilledButton(
                style: FilledButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  disabledBackgroundColor: Colors.grey[200],
                  backgroundColor: Colors.blue,
                ),
                onPressed: (isEmailValid && isPinValid && isPinConfirmValid)
                    ? () {}
                    : null,
                child: Text('Register'),
              );
            })
          ],
        ));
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
}
