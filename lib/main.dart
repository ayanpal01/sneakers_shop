import 'package:flutter/material.dart';
import 'package:sneakers_shop/pages/intro_pages.dart';
import 'package:provider/provider.dart';
import 'package:sneakers_shop/models/cart.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => Cart(),
      builder: (context, child) => const MaterialApp(
        color: Color(0xFFBDBDBD),
        debugShowCheckedModeBanner: false,
        home: IntroPage(),
      ),
    );
  }
}
