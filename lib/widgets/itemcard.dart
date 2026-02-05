import 'package:flutter/material.dart';
import 'package:newsapp/Model/itemmode.dart';
import 'package:newsapp/Screens/categorynews.dart';

class Itemcard extends StatelessWidget {
  const Itemcard({super.key, required this.itemMode});

  final ItemModel itemMode;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) {
            return Categorynews(
              category: itemMode.name,
            );
          }),
        );
      },
      child: Container(
        margin: EdgeInsets.only(right: 7),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage(itemMode.image),
          ),
          color: Colors.amber,
          borderRadius: BorderRadius.all(
            Radius.circular(7),
          ),
        ),
        height: 110,
        width: 220,
        child: Text(
          itemMode.name,
          style: TextStyle(
            fontSize: 20,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
