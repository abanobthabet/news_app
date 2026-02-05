import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:newsapp/Model/articalmodel.dart';
import 'package:newsapp/Service/news_service.dart';
import 'package:newsapp/widgets/newslistview.dart';

class newslistbulider1 extends StatefulWidget {
  const newslistbulider1({
    super.key,
    required this.catagory,
  });
  final String catagory;
  @override
  State<newslistbulider1> createState() => _newslistbulider1State();
}

class _newslistbulider1State extends State<newslistbulider1> {
  var future;
  @override
  void initState() {
    super.initState();
    future = NewsService(Dio()).gettopheadlinesNews(category: widget.catagory);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Articalmodel>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return NewsListView(articals: snapshot.data!);
        } else if (snapshot.hasError) {
          return SliverFillRemaining(
            child: Center(
              child: Text(
                'Error',
                style: TextStyle(
                  fontSize: 30,
                  color: Colors.red,
                ),
              ),
            ),
          );
        } else {
          return SliverFillRemaining(
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
      },
    );
  }
}
