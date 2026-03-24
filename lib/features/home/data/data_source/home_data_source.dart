import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import 'package:riverpod_app/core/network/end_point.dart';
import 'package:riverpod_app/features/home/data/models/joke_response/joke_response.dart';

part 'home_data_source.g.dart';

@injectable
@RestApi()
abstract class HomeDataSource {
  @FactoryMethod()
  factory HomeDataSource(Dio dio) = _HomeDataSource;

  @GET(EndPoints.jokeUrl)
  Future<JokeResponse> getJoke();
}
