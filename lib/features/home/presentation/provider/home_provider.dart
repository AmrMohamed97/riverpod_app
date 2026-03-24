import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/core/di/dependency_injection.dart';
import 'package:riverpod_app/features/home/data/models/joke_response/joke_response.dart';
import 'package:riverpod_app/features/home/data/repo/home_repo.dart';
import 'package:riverpod_app/features/home/presentation/controller/home_controller.dart';

/// Single source of truth for the home feature provider.
/// Riverpod creates [HomeController]; [HomeRepo] is resolved from GetIt.
final homeControllerProvider =
    AsyncNotifierProvider<HomeController, JokeResponse>(
  () => HomeController(getIt<HomeRepo>()),
);
