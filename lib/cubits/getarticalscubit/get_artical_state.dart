import 'package:newsapp/Model/articalmodel.dart';

class Getarticalstate {}

class Initiallodingartical extends Getarticalstate {}

class Lodedartical extends Getarticalstate {
  List<Articalmodel> artical;

  Lodedartical({required this.artical});
}

class Failureartical extends Getarticalstate {}
