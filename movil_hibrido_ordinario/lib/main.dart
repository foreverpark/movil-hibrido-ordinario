import 'package:flutter/material.dart';
import 'package:movil_hibrido_ordinario/login/LoginApi.dart';
import 'package:movil_hibrido_ordinario/login/LoginScreen.dart';
import 'package:movil_hibrido_ordinario/login/LoginService.dart';
import 'package:http/http.dart' as http;

void main() {
  final httpClient = http.Client();
  final loginService = LoginService(loginApi: LoginApi(httpClient: httpClient));
  runApp(MainApp(loginService: loginService));
}

class MainApp extends StatelessWidget {
  final LoginService loginService;

  const MainApp({super.key, required this.loginService});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: LoginScreen());
  }
}
