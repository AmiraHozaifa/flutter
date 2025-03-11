import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:poc_app/blocs/authentication/login_bloc/login_event.dart';
import 'package:poc_app/blocs/authentication/login_bloc/login_state.dart';
import 'package:poc_app/models/user_model.dart';
import 'package:poc_app/network_layer/auth_interceptor.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(FormIsInvalid()) {
    on<ValidateForm>(_onValidateForm);
    on<LoginUser>(_onLoginUser);
  }

  void _onValidateForm(ValidateForm event, Emitter<LoginState> emit) {
    emit(
        (event.emailState && event.pinState) ? FormIsValid() : FormIsInvalid());
  }

  Future<void> _onLoginUser(LoginUser event, Emitter<LoginState> emit) async {
    emit(LoadingState());

    final DioClient dioClient = DioClient();
    try {
      final response = await dioClient.dio.post(
        '/auth/login',
        data: {
          'user_email': event.email,
          'user_pass': event.pin,
        },
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        LoginResponse apiResponse = LoginResponse.fromJson(response.data);

        final prefs = await SharedPreferences.getInstance();
        prefs.setString("user_token", apiResponse.token ?? '');
        prefs.setString("user_refresh_token", apiResponse.refreshToken ?? '');

        if (apiResponse.userData != null) {
          saveUserData(apiResponse.userData!);
        }

        emit(RequestSuccess(apiResponse));
      } else {
        emit(RequestError("failed"));
      }
    } catch (e) {
      emit(RequestError("Error: $e"));
    }
  }

  Future<void> saveUserData(UserData user) async {
    final prefs = await SharedPreferences.getInstance();
    
    prefs.setString("user_name", user.name ?? '');
    prefs.setString("user_email", user.email ?? '');
    prefs.setString("user_num", user.phoneNumber ?? '');
    prefs.setString("user_dob", user.dateOfBirth ?? '');
    prefs.setString("user_national_id", user.nationalID ?? '');

  }
}
