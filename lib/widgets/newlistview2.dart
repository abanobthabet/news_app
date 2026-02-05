import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:newsapp/Model/articalmodel.dart';
import 'package:newsapp/Service/news_service.dart';
import 'package:newsapp/widgets/newslistview.dart';

class NEWLISTVIEW extends StatefulWidget {
  final String category;
  const NEWLISTVIEW({
    super.key,required this.category
  });

  @override
  State<NEWLISTVIEW> createState() => _NEWLISTVIEWState();
}

class _NEWLISTVIEWState extends State<NEWLISTVIEW> {
  var future;
  @override
  void initState() {
    future = NewsService(Dio()).gettopheadlinesNews(category:widget.category );
    super.initState();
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
              child: Text('data'),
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
