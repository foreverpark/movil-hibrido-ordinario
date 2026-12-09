class UserCredentialsDto {
  final String email;
  final String password;

  UserCredentialsDto({required this.email, required this.password});

  Map<String, dynamic> toJson() => {'email': email, 'password': password};
}

class AuthResponseDto {
  final String accessToken;
  final String refreshToken;

  AuthResponseDto({required this.accessToken, required this.refreshToken});

  factory AuthResponseDto.fromJson(Map<String, dynamic> json) {
    return AuthResponseDto(
      accessToken: json['access_token'] ?? '',
      refreshToken: json['refresh_token'] ?? '',
    );
  }
}
