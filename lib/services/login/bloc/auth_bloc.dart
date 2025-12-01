import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../api/failure.dart';
import '../../../api/service_locator.dart';
import '../../../view/utility/Utils.dart';
import '../../../view/utility/loading_status.dart';
import '../model/login_model.dart';
import '../repository/auth_repo.dart';

part 'auth_bloc.freezed.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.loading(LoadingStatus l) = _$LoadingState;

  const factory AuthState.success(LoadingStatus l, LoginModel loginModel) =
      _$SuccessState;

  const factory AuthState.passwordVisibility(bool visible) =
      _$PasswordVisibility;

  const factory AuthState.failure(LoadingStatus l, Failure failure) =
      _$FailureState;
}

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.signIn({String? userName, String? password}) =
      _signIn;
}

@LazySingleton()
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final authRepo = getIt.get<AuthRepository>();

  AuthBloc() : super(const AuthState.loading(LoadingStatus.initial)) {
    on<AuthEvent>((event, emit) async {
      await event.when(
        signIn: (String? userName, String? password) async {
          try {
            emit(const AuthState.loading(LoadingStatus.loading));
            if (userName == "" || password == "") {
              Utils.showToast("Field cannot be empty");
              emit(
                AuthState.failure(LoadingStatus.fail, Failure.serverError()),
              );
            } else {
              final resp = await authRepo.signIn(
                userName: userName ?? "",
                password: password ?? "",
              );
              // final resp = await authRepo.signIn();

              resp.fold(
                (left) => emit(AuthState.failure(LoadingStatus.fail, left)),
                (right) =>
                    emit(AuthState.success(LoadingStatus.success, right)),
              );
            }
          } catch (e) {
            emit(
              AuthState.failure(
                LoadingStatus.fail,
                Failure.anotherFailure(e.toString()),
              ),
            );
          }
        },
        // passwordVisibility: (v) {
        //   emit(const AuthState.loading(LoadingStatus.initial));
        //   emit(AuthState.passwordVisibility(v ?? false));
        // },
      );
    });
  }
}
