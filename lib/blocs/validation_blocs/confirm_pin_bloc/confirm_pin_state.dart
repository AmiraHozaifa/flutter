import 'package:flutter/material.dart';

abstract class ConfirmPinState {
  final Color borderColor;
  final String placeholder;
  ConfirmPinState({required this.borderColor, required this.placeholder});
}

// Confirm Pin
class InitialConfirmPinState extends ConfirmPinState {
  InitialConfirmPinState() : super(borderColor: Colors.transparent, placeholder: 'Confirm Pin');
}

class PinConfirmIsValid extends ConfirmPinState {
  PinConfirmIsValid() : super(borderColor: Colors.green, placeholder: 'Confirm Pin');
}

class PinConfirmIsInvalid extends ConfirmPinState {
  final String message;

  PinConfirmIsInvalid(this.message) : super(borderColor: Colors.red, placeholder: 'Confirm Pin');
}

