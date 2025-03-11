import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:poc_app/blocs/validation_blocs/email_bloc/email_event.dart';
import 'package:poc_app/blocs/validation_blocs/email_bloc/email_state.dart';


class EmailBloc extends Bloc<EmailEvent, EmailState> {
  EmailBloc() : super(InitialEmailState()) {
    on<ValidateEmail>(_onValidateEmail);
  }

  void _onValidateEmail(ValidateEmail event, Emitter<EmailState> emit) {
    if (event.email.isEmpty) {
      emit(InitialEmailState());
      return;
    }
    
    if (event.email.toLowerCase().contains('@') && event.email.toLowerCase().contains('.com') ) {
      emit(EmailIsValid());
    } else {
      emit(EmailIsInvalid('Email is incorrect'));
    }
  }
}