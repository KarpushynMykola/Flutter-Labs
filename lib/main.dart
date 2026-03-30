import 'package:flutter/material.dart';
import 'pages/splash.dart';
import 'pages/home.dart';
import 'pages/details.dart';
import 'pages/forecast.dart';
import 'pages/location.dart';
import 'pages/setting.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Лабораторна №3',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashPage(),
        '/home': (context) => const HomePage(),
        '/details': (context) => const DetailsPage(),
        '/forecast': (context) => const ForecastPage(),
        '/location': (context) => const LocationPage(),
        '/setting': (context) => const SettingPage(),
      },
    );
  }
}