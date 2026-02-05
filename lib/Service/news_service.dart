import 'package:dio/dio.dart';
import 'package:newsapp/Model/articalmodel.dart';

class NewsService {
  final Dio dio;
  NewsService(this.dio);

  Future<List<Articalmodel>> gettopheadlinesNews(
      {required String category}) async {
    try {
      Response response = await dio.get(
          'https://newsapi.org/v2/top-headlines?apiKey=d8de66f497ab4e2e93017fdf98e02e9e&category=$category&country=us');
   
      Map<String, dynamic> jasondate = response.data;

      List<dynamic> articals = jasondate['articles'];

      List<Articalmodel> articallist = [];

      for (var artical in articals) {
        Articalmodel articalmodel = Articalmodel(
            image: artical['urlToImage'],
            titel: artical['title'],
            subtitel: artical['description']);

        articallist.add(articalmodel);
      }

      return articallist;
    } catch (e) {
      return [];
    }
  }
}
