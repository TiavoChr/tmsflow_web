import 'package:flutter/material.dart';
import 'package:tmsflow_web/pages/login_page.dart';
import 'package:tmsflow_web/pages/home_page.dart';

void main() {
  runApp(const TMSflowApp());
}

class TMSflowApp extends StatelessWidget {
  const TMSflowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TMSflow',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
      },
    );
  }
}
