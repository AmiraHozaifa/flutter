
import 'package:flutter/material.dart';

abstract class EmailState {
  final Color borderColor;
  final String placeholder;

  EmailState({required this.borderColor, required this.placeholder});
}

class InitialEmailState extends EmailState {
  InitialEmailState() : super(borderColor: Colors.transparent, placeholder: 'Email');
}

class EmailIsValid extends EmailState {
  EmailIsValid() : super(borderColor: Colors.green, placeholder: 'Email');
}

class EmailIsInvalid extends EmailState { 
  final String message;

  EmailIsInvalid(this.message) : super(borderColor: Colors.red, placeholder: 'Email');
}


