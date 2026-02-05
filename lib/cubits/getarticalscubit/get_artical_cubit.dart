import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/Model/articalmodel.dart';
import 'package:newsapp/Service/news_service.dart';
import 'package:newsapp/cubits/getarticalscubit/get_artical_state.dart';

class Getarticalcubit extends Cubit<Getarticalstate> {
  List<Articalmodel>? artical;
  Getarticalcubit() : super(Initiallodingartical());

  getartical({required String category}) async {
    try {
       artical =
          await NewsService(Dio()).gettopheadlinesNews(category: category);
      emit(
        Lodedartical(artical: artical!),
      );
    } catch (e) {
      emit(Failureartical());
    }
  }
}
