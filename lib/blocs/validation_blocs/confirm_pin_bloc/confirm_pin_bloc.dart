import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:poc_app/blocs/validation_blocs/confirm_pin_bloc/confirm_pin_event.dart';
import 'package:poc_app/blocs/validation_blocs/confirm_pin_bloc/confirm_pin_state.dart';


class ConfirmPinBloc extends Bloc<ConfirmPinEvent, ConfirmPinState> {

  ConfirmPinBloc() : super(InitialConfirmPinState()) {

    on<ValidatePINConfirm>(_onValidateConfirmPin);
  }

  void _onValidateConfirmPin(ValidatePINConfirm event, Emitter<ConfirmPinState> emit) {
    if (event.pinConfirm.isEmpty) {
      emit(InitialConfirmPinState());
      return;
    }
    
    if (event.pinConfirm.length == 6 && _isNumeric(event.pinConfirm) && event.pinConfirm == event.pinToConfirm ) {
      emit(PinConfirmIsValid());
    } else {
      emit(PinConfirmIsInvalid('Pin doesn\'t match'));
    }
  }

  bool _isNumeric(String str) {
    final numericRegex = RegExp(r'^[0-9]+$');
    return numericRegex.hasMatch(str);
  }
}