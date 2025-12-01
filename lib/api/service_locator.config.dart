// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:Rasta_AI/api/dio_client.dart' as _i776;
import 'package:Rasta_AI/api/pre_registered_module.dart' as _i148;
import 'package:Rasta_AI/services/login/bloc/auth_bloc.dart' as _i305;
import 'package:Rasta_AI/services/login/repository/auth_repo.dart' as _i320;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i305.AuthBloc>(() => _i305.AuthBloc());
    gh.factory<_i776.DioClient>(() => _i776.DioClient(gh<_i361.Dio>()));
    gh.lazySingleton<_i320.AuthRepository>(
      () => _i320.AuthRepository(gh<_i776.DioClient>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i148.RegisterModule {}
