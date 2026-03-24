import 'package:dartz/dartz.dart';
import 'package:riverpod_app/core/error/failure.dart';
import 'package:riverpod_app/features/home/data/models/joke_response/joke_response.dart';

abstract class HomeRepo {
  Future<Either<Failure, JokeResponse>> getJoke();
}
