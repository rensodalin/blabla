import 'package:flutter/material.dart';
import 'ui/screens/ride_pref/ride_pref_screen.dart';
import 'ui/theme/theme.dart';
import 'dummy_data/dummy_data.dart';
import 'ui/screens/test/bla_button_test_screen.dart';

void main() {
  initDummyData();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: RidePrefScreen(),
    );
  }
}
