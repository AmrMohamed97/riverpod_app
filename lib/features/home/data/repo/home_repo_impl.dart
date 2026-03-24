import 'package:dartz/dartz.dart';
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
  Future<Either<Failure, JokeResponse>> getJoke() async {
    try {
      final response = await homeDataSource.getJoke();
      return Right(response);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }
}
