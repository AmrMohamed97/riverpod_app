import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/features/home/data/models/joke_response/joke_response.dart';
import 'package:riverpod_app/features/home/data/repo/home_repo.dart';

/// Manages the async state for the home joke feature.
/// Provider declaration lives in home_provider.dart.
class HomeController extends AsyncNotifier<JokeResponse> {
  final HomeRepo homeRepo;
  HomeController(this.homeRepo);

  @override
  Future<JokeResponse> build() => _fetch();

  Future<JokeResponse> _fetch() async {
    final result = await homeRepo.getJoke();
    return result.fold(
      (failure) => throw Exception(failure.toString()),
      (joke) => joke,
    );
  }

  /// Refresh / retry — resets to loading then resolves.
  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_fetch);
  }
}
