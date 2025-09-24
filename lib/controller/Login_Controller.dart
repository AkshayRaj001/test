import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'api_Url.dart';

class AuthController with ChangeNotifier {
  bool _isLoading = false;
  String? _loginMessage;
  String? _fistname;
  String? _lastname;
  bool _isSuccess = false;

  bool get isLoading => _isLoading;
  String? get loginMessage => _loginMessage;
  String? get fistname => _fistname;
  String? get lastname => _lastname;
  bool get isSuccess => _isSuccess;

  final Dio _dio = Dio();

  Future<void> login(String phone, String Password) async {
    _isLoading = true;
    _loginMessage = null;
    _fistname = null;
    _isSuccess = false;
    notifyListeners();

    try {
      final String url = "${ApiConstants.baseUrl}auth/login";

      final payload = {
        "username":phone,
        "password":Password};

      print("Request URL: $url");
      print("Payload: $payload");

      final response = await _dio.post(
        url,
        data: payload,
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
          },
        ),
      );

      print("Status Code: ${response.statusCode}");
      print("Response Data: ${response.data}");

      if (response.statusCode == 200 && response.data != null) {
        final jsonData = Map<String, dynamic>.from(response.data);
        _isSuccess = true;
        _fistname = jsonData["firstName"]?.toString();
        _lastname=jsonData["lastName"]?.toString();
        print("_otpCode*************************$_fistname");
        print("_otpCode*************************$_lastname");
        _loginMessage = "login successfully";

        print("_otpCode*************************$_loginMessage");
        final SharedPreferences prefs = await SharedPreferences.getInstance();

        await prefs.setString('fistname', '$_fistname');
        await prefs.setString('lastname', '$_lastname');

      } else {
        _loginMessage = "Server error: ${response.statusCode}";
      }
    } catch (e) {
      _loginMessage = "Login failed. Error: ${e.toString()}";
    }

    _isLoading = false;
    notifyListeners();
  }
}
