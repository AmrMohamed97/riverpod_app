import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:riverpod_app/core/error/failure.dart';
import 'package:riverpod_app/features/home/data/data_source/home_data_source.dart';
import 'package:riverpod_app/features/home/data/models/joke_response/joke_response.dart';
import 'package:riverpod_app/features/home/data/repo/home_repo.dart';

@Injectable(as: HomeRepo)
class HomeRepoImpl implements HomeRepo {
  final HomeDataSource homeDataSource;
  HomeRepoImpl(this.homeDataSource);

  @override
  Future<JokeResponse> getJoke() async {
    try {
      return await homeDataSource.getJoke();
    } on DioException catch (e) {
      throw ServerFailure.fromDioError(e);
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }
}
