import 'package:flutter/material.dart';
import 'package:newsapp/widgets/newlistview2.dart';
import 'package:newsapp/widgets/newslistbulider1.dart';

class Categorynews extends StatelessWidget {
  final String category;
  const Categorynews({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'News',
          style: TextStyle(color: Colors.orange),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          NEWLISTVIEW(category: category)
        ],
      ),
    );
  }
}
