import 'package:flutter/material.dart';
import 'package:onlie_food_order/pages/Login_page.dart';
import 'package:onlie_food_order/pages/register_page.dart';
import 'package:onlie_food_order/themes/theme_provider.dart';
import 'package:provider/provider.dart';

import 'auth/login_or_register_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginOrRegisterPage(),
      theme: Provider.of<ThemeProvider>(context).themData,
    );
  }
}
