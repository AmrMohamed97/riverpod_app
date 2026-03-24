import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/features/home/data/models/joke_response/joke_response.dart';
import 'package:riverpod_app/features/home/data/repo/home_repo.dart';
import 'package:riverpod_app/core/di/dependency_injection.dart';


/// Single source of truth for the home feature provider.
/// Riverpod creates [HomeController]; [HomeRepo] is resolved from GetIt.
final homeControllerProvider =
    AsyncNotifierProvider<HomeController, JokeResponse>(
  () => HomeController(getIt<HomeRepo>()),
);



/// Manages the async state for the home joke feature.
/// Provider declaration lives in home_provider.dart.
class HomeController extends AsyncNotifier<JokeResponse> {
  final HomeRepo homeRepo;
  HomeController(this.homeRepo);

  @override
  Future<JokeResponse> build() => homeRepo.getJoke();

  /// Re-triggers build() → loading → data/error.
  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}
