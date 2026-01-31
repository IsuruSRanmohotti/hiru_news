import 'package:flutter/material.dart';

class NewsViewScreen extends StatefulWidget {
  final String newsId;
  const NewsViewScreen({super.key, required this.newsId});

  @override
  State<NewsViewScreen> createState() => _NewsViewScreenState();
}

class _NewsViewScreenState extends State<NewsViewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white);
  }
}
