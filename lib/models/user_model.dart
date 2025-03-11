class LoginResponse {
  final String? token;
  final String? refreshToken;
  final UserData? userData;

  LoginResponse({this.refreshToken, this.token, this.userData});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json['access_token'],
      refreshToken: json['refresh_token'],
      userData: json['user_data'] != null ? UserData.fromJson(json['user_data']) : null,
    );
  }
}

class UserData {
  final String? name;
  final String? email;
  final String? nationalID;
  final String? phoneNumber;
  final String? dateOfBirth;

  UserData(
      {this.name,
      this.email,
      this.nationalID,
      this.phoneNumber,
      this.dateOfBirth});

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
        name: json['user_name'],
        email: json['user_email'],
        nationalID: json['user_national_id'],
        phoneNumber: json['user_phone_number'],
        dateOfBirth: json['user_dob']);
  }
}
