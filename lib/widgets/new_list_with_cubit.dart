import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/cubits/getarticalscubit/get_artical_cubit.dart';
import 'package:newsapp/cubits/getarticalscubit/get_artical_state.dart';
import 'package:newsapp/widgets/newslistview.dart';

class NewListCubit extends StatelessWidget {
  final String category;
  const NewListCubit({
    super.key, required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Getarticalcubit(),
      child: Builder(builder: (context) {
        var getartical = BlocProvider.of<Getarticalcubit>(context);
        getartical.getartical(category:category);
        return BlocBuilder<Getarticalcubit, Getarticalstate>(
          builder: (context, state) {
            if (state is Initiallodingartical) {
              return SliverFillRemaining(
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              );
            } else if (state is Lodedartical) {
              return NewsListView(articals: state.artical);
            } else {
              return Text('error');
            }
          },
        );
      }),
    );
  }
}
