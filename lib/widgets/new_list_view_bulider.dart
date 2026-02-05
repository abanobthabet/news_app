import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:newsapp/Model/articalmodel.dart';
import 'package:newsapp/Service/news_service.dart';
import 'package:newsapp/widgets/newslistview.dart';

class New_list_view_bulider extends StatefulWidget {
  const New_list_view_bulider({
    super.key,
  });

  @override
  State<New_list_view_bulider> createState() => _New_list_view_buliderState();
}

class _New_list_view_buliderState extends State<New_list_view_bulider> {
  List<Articalmodel> articals = [];
  bool isloding = true;

  @override
  void initState() {
    super.initState();

    getnews();
  }

  void getnews() async {
    articals = await NewsService(Dio()).gettopheadlinesNews(category: '');
    isloding = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return isloding
        ? SliverFillRemaining(
            child: Center(
              child: CircularProgressIndicator(),
            ),
          )
        : articals.isNotEmpty
            ? NewsListView(articals: articals)
            : SliverFillRemaining(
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
  }
}
