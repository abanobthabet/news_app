import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:newsapp/Model/articalmodel.dart';
import 'package:newsapp/Service/news_service.dart';
import 'package:newsapp/main.dart';
import 'package:newsapp/widgets/Categorynews.dart';

class NewsListView extends StatelessWidget {
  final List<Articalmodel> articals;

  const NewsListView({super.key, required this.articals});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(childCount: articals.length,
          (context, index) {
        return Category(
          artical: articals[index],
        );
      }),
    );
  }
}
