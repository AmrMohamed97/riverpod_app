// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:riverpod_app/core/di/dependency_injection.dart' as _i839;
import 'package:riverpod_app/core/network/dio/dio_factory.dart' as _i914;
import 'package:riverpod_app/core/network/dio/dio_interceptor.dart' as _i367;
import 'package:riverpod_app/features/home/data/data_source/home_data_source.dart'
    as _i643;
import 'package:riverpod_app/features/home/data/repo/home_repo.dart' as _i683;
import 'package:riverpod_app/features/home/data/repo/home_repo_impl.dart'
    as _i344;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    final dioFactory = _$DioFactory();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => registerModule.secureStorage,
    );
    gh.lazySingleton<_i361.LogInterceptor>(() => registerModule.logInterceptor);
    gh.factory<_i367.CustomInterceptor>(
      () => _i367.CustomInterceptor(
        gh<_i460.SharedPreferences>(),
        gh<_i558.FlutterSecureStorage>(),
      ),
    );
    gh.factory<_i361.Dio>(
      () => dioFactory.getDio(gh<_i367.CustomInterceptor>()),
    );
    gh.factory<_i643.HomeDataSource>(
      () => _i643.HomeDataSource(gh<_i361.Dio>()),
    );
    gh.factory<_i683.HomeRepo>(
      () => _i344.HomeRepoImpl(gh<_i643.HomeDataSource>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i839.RegisterModule {}

class _$DioFactory extends _i914.DioFactory {}
