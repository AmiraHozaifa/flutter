import 'package:flutter/material.dart';

abstract class PinState {
  final Color borderColor;
  final String placeholder;
  PinState({required this.borderColor, required this.placeholder});
}

// Pin
class InitialPinState extends PinState {
  InitialPinState() : super(borderColor: Colors.transparent, placeholder: 'Pin');
}

class PinIsValid extends PinState {
PinIsValid() : super(borderColor: Colors.green, placeholder: 'Pin');
}

class PinIsInvalid extends PinState {
  final String message;

  PinIsInvalid(this.message) : super(borderColor: Colors.red, placeholder: 'Pin');
}