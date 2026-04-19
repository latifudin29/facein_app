import 'package:flutter/material.dart';
import 'package:facein_app/faetures/splash/splash_page.dart';
import 'package:facein_app/faetures/auth/login_page.dart';
import 'package:facein_app/faetures/home/home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (_) => SplashScreen(),
        '/login': (_) => LoginScreen(),
        '/home': (_) => HomeScreen(),
      },
    );
  }
}
