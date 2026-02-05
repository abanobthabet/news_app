import 'package:flutter/material.dart';
import 'package:newsapp/Model/itemmode.dart';
import 'package:newsapp/widgets/itemcard.dart';

class Itemlistview extends StatelessWidget {
  const Itemlistview({super.key});

  final List<ItemModel> categories = const [
    ItemModel(
      image: 'assets/business.avif',
      name: 'Business',
    ),
    ItemModel(
      image: 'assets/entertaiment.avif',
      name: 'Entertainment',
    ),
    ItemModel(
      image: 'assets/health.avif',
      name: 'Health',
    ),
    ItemModel(
      image: 'assets/science.avif',
      name: 'Science',
    ),
    ItemModel(
      image: 'assets/technology.jpeg',
      name: 'Technology',
    ),
    ItemModel(
      image: 'assets/sports.avif',
      name: 'Sports',
    ),
    ItemModel(
      image: 'assets/general.avif',
      name: 'General',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ListView.builder(
          physics: BouncingScrollPhysics(),
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return Itemcard(
              itemMode: categories[index],
            );
          }),
    );
  }
}
