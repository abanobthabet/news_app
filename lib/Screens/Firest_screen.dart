import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/cubits/getarticalscubit/get_artical_cubit.dart';
import 'package:newsapp/widgets/itemcard.dart';
import 'package:newsapp/widgets/itemlistview.dart';
import 'package:newsapp/widgets/Categorynews.dart';
import 'package:newsapp/widgets/new_list_view_bulider.dart';
import 'package:newsapp/widgets/new_list_with_cubit.dart';
import 'package:newsapp/widgets/newlistview2.dart';
import 'package:newsapp/widgets/newslistbulider1.dart';
import 'package:newsapp/widgets/newslistview.dart';

class FirestScreen extends StatelessWidget {
  const FirestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'News',
              style: TextStyle(color: Colors.black),
            ),
            SizedBox(
              width: 5,
            ),
            Text(
              'Cloud',
              style: TextStyle(color: Colors.orange),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: CustomScrollView(
          physics: BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: Itemlistview()),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 15,
              ),
            ),
            NewListCubit(category: 'General',)
          ],
        ),
      ),
    );
  }
}

