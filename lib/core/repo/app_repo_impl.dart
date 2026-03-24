// import 'package:dartz/dartz.dart';
// import 'package:dental_clinic/core/data_source/app_data_source.dart';
// import 'package:dental_clinic/core/error/failure.dart';
// import 'package:dental_clinic/core/models/empty_data_response.dart';
// import 'package:dental_clinic/core/repo/app_repo.dart';
// import 'package:dio/dio.dart';
// import 'package:injectable/injectable.dart';

// @Injectable(as: AppRepo)
// class AppRepoImpl implements AppRepo {
//   final AppDataSource _apiService;
//   AppRepoImpl(this._apiService);
//   @override
//   Future<Either<Failure, EmptyDataResponse>> logout() async {
//     try {
//       final response = await _apiService.logout();
//       return Right(response);
//     } catch (error) {
//       // debugPrint(error.toString());
//       if (error is DioException) {
//         return Left(ServerFailure.fromDioError(error));
//       }
//       return Left(ServerFailure(error.toString()));
//     }
//   }
// }
