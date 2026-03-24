import 'package:riverpod_app/features/home/data/models/joke_response/joke_response.dart';

abstract class HomeRepo {
  Future<JokeResponse> getJoke();
}
