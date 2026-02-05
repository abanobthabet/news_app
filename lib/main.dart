import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:newsapp/Screens/Firest_screen.dart';
import 'package:newsapp/Service/news_service.dart';

void main() {
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FirestScreen(),
    );
  }
}
