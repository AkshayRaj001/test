import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  String fistname = '';
  String lastname = '';
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      readData();

      Navigator.pushReplacementNamed(context, '/login');
    });
  }

  Future<void> readData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    fistname = prefs.getString('fistname')!;
    lastname = prefs.getString('lastname')!;
    print('Username@@@@@@@@@@@@@@@@@: $fistname');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(),
    );
  }
}
