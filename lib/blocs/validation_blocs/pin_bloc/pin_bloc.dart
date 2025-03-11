import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:poc_app/blocs/validation_blocs/pin_bloc/pin_event.dart';
import 'package:poc_app/blocs/validation_blocs/pin_bloc/pin_state.dart';


class PinBloc extends Bloc<PinEvent, PinState> {

  PinBloc() : super(InitialPinState()) {

    on<ValidatePIN>(_onValidatePin);
  }

  void _onValidatePin(ValidatePIN event, Emitter<PinState> emit) {

    if (event.pin.isEmpty) {
      emit(InitialPinState());
      return;
    }
    
    if (event.pin.length == 6 && _isNumeric(event.pin)) {
      emit(PinIsValid());
    } else {
      emit(PinIsInvalid('Pin is incorrect'));
    }
  }

  bool _isNumeric(String str) {
    final numericRegex = RegExp(r'^[0-9]+$');
    return numericRegex.hasMatch(str);
  }
}