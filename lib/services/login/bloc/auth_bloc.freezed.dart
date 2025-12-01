// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AuthState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LoadingStatus l) loading,
    required TResult Function(LoadingStatus l, LoginModel loginModel) success,
    required TResult Function(bool visible) passwordVisibility,
    required TResult Function(LoadingStatus l, Failure failure) failure,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LoadingStatus l)? loading,
    TResult? Function(LoadingStatus l, LoginModel loginModel)? success,
    TResult? Function(bool visible)? passwordVisibility,
    TResult? Function(LoadingStatus l, Failure failure)? failure,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LoadingStatus l)? loading,
    TResult Function(LoadingStatus l, LoginModel loginModel)? success,
    TResult Function(bool visible)? passwordVisibility,
    TResult Function(LoadingStatus l, Failure failure)? failure,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_$LoadingState value) loading,
    required TResult Function(_$SuccessState value) success,
    required TResult Function(_$PasswordVisibility value) passwordVisibility,
    required TResult Function(_$FailureState value) failure,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_$LoadingState value)? loading,
    TResult? Function(_$SuccessState value)? success,
    TResult? Function(_$PasswordVisibility value)? passwordVisibility,
    TResult? Function(_$FailureState value)? failure,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_$LoadingState value)? loading,
    TResult Function(_$SuccessState value)? success,
    TResult Function(_$PasswordVisibility value)? passwordVisibility,
    TResult Function(_$FailureState value)? failure,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthStateCopyWith<$Res> {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) then) =
      _$AuthStateCopyWithImpl<$Res, AuthState>;
}

/// @nodoc
class _$AuthStateCopyWithImpl<$Res, $Val extends AuthState>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$$LoadingStateImplCopyWith<$Res> {
  factory _$$$LoadingStateImplCopyWith(
    _$$LoadingStateImpl value,
    $Res Function(_$$LoadingStateImpl) then,
  ) = __$$$LoadingStateImplCopyWithImpl<$Res>;
  @useResult
  $Res call({LoadingStatus l});
}

/// @nodoc
class __$$$LoadingStateImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$$LoadingStateImpl>
    implements _$$$LoadingStateImplCopyWith<$Res> {
  __$$$LoadingStateImplCopyWithImpl(
    _$$LoadingStateImpl _value,
    $Res Function(_$$LoadingStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? l = null}) {
    return _then(
      _$$LoadingStateImpl(
        null == l
            ? _value.l
            : l // ignore: cast_nullable_to_non_nullable
                  as LoadingStatus,
      ),
    );
  }
}

/// @nodoc

class _$$LoadingStateImpl
    with DiagnosticableTreeMixin
    implements _$LoadingState {
  const _$$LoadingStateImpl(this.l);

  @override
  final LoadingStatus l;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthState.loading(l: $l)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AuthState.loading'))
      ..add(DiagnosticsProperty('l', l));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$$LoadingStateImpl &&
            (identical(other.l, l) || other.l == l));
  }

  @override
  int get hashCode => Object.hash(runtimeType, l);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$$LoadingStateImplCopyWith<_$$LoadingStateImpl> get copyWith =>
      __$$$LoadingStateImplCopyWithImpl<_$$LoadingStateImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LoadingStatus l) loading,
    required TResult Function(LoadingStatus l, LoginModel loginModel) success,
    required TResult Function(bool visible) passwordVisibility,
    required TResult Function(LoadingStatus l, Failure failure) failure,
  }) {
    return loading(l);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LoadingStatus l)? loading,
    TResult? Function(LoadingStatus l, LoginModel loginModel)? success,
    TResult? Function(bool visible)? passwordVisibility,
    TResult? Function(LoadingStatus l, Failure failure)? failure,
  }) {
    return loading?.call(l);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LoadingStatus l)? loading,
    TResult Function(LoadingStatus l, LoginModel loginModel)? success,
    TResult Function(bool visible)? passwordVisibility,
    TResult Function(LoadingStatus l, Failure failure)? failure,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(l);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_$LoadingState value) loading,
    required TResult Function(_$SuccessState value) success,
    required TResult Function(_$PasswordVisibility value) passwordVisibility,
    required TResult Function(_$FailureState value) failure,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_$LoadingState value)? loading,
    TResult? Function(_$SuccessState value)? success,
    TResult? Function(_$PasswordVisibility value)? passwordVisibility,
    TResult? Function(_$FailureState value)? failure,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_$LoadingState value)? loading,
    TResult Function(_$SuccessState value)? success,
    TResult Function(_$PasswordVisibility value)? passwordVisibility,
    TResult Function(_$FailureState value)? failure,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _$LoadingState implements AuthState {
  const factory _$LoadingState(final LoadingStatus l) = _$$LoadingStateImpl;

  LoadingStatus get l;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$$LoadingStateImplCopyWith<_$$LoadingStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$$SuccessStateImplCopyWith<$Res> {
  factory _$$$SuccessStateImplCopyWith(
    _$$SuccessStateImpl value,
    $Res Function(_$$SuccessStateImpl) then,
  ) = __$$$SuccessStateImplCopyWithImpl<$Res>;
  @useResult
  $Res call({LoadingStatus l, LoginModel loginModel});
}

/// @nodoc
class __$$$SuccessStateImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$$SuccessStateImpl>
    implements _$$$SuccessStateImplCopyWith<$Res> {
  __$$$SuccessStateImplCopyWithImpl(
    _$$SuccessStateImpl _value,
    $Res Function(_$$SuccessStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? l = null, Object? loginModel = null}) {
    return _then(
      _$$SuccessStateImpl(
        null == l
            ? _value.l
            : l // ignore: cast_nullable_to_non_nullable
                  as LoadingStatus,
        null == loginModel
            ? _value.loginModel
            : loginModel // ignore: cast_nullable_to_non_nullable
                  as LoginModel,
      ),
    );
  }
}

/// @nodoc

class _$$SuccessStateImpl
    with DiagnosticableTreeMixin
    implements _$SuccessState {
  const _$$SuccessStateImpl(this.l, this.loginModel);

  @override
  final LoadingStatus l;
  @override
  final LoginModel loginModel;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthState.success(l: $l, loginModel: $loginModel)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AuthState.success'))
      ..add(DiagnosticsProperty('l', l))
      ..add(DiagnosticsProperty('loginModel', loginModel));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$$SuccessStateImpl &&
            (identical(other.l, l) || other.l == l) &&
            (identical(other.loginModel, loginModel) ||
                other.loginModel == loginModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, l, loginModel);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$$SuccessStateImplCopyWith<_$$SuccessStateImpl> get copyWith =>
      __$$$SuccessStateImplCopyWithImpl<_$$SuccessStateImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LoadingStatus l) loading,
    required TResult Function(LoadingStatus l, LoginModel loginModel) success,
    required TResult Function(bool visible) passwordVisibility,
    required TResult Function(LoadingStatus l, Failure failure) failure,
  }) {
    return success(l, loginModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LoadingStatus l)? loading,
    TResult? Function(LoadingStatus l, LoginModel loginModel)? success,
    TResult? Function(bool visible)? passwordVisibility,
    TResult? Function(LoadingStatus l, Failure failure)? failure,
  }) {
    return success?.call(l, loginModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LoadingStatus l)? loading,
    TResult Function(LoadingStatus l, LoginModel loginModel)? success,
    TResult Function(bool visible)? passwordVisibility,
    TResult Function(LoadingStatus l, Failure failure)? failure,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(l, loginModel);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_$LoadingState value) loading,
    required TResult Function(_$SuccessState value) success,
    required TResult Function(_$PasswordVisibility value) passwordVisibility,
    required TResult Function(_$FailureState value) failure,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_$LoadingState value)? loading,
    TResult? Function(_$SuccessState value)? success,
    TResult? Function(_$PasswordVisibility value)? passwordVisibility,
    TResult? Function(_$FailureState value)? failure,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_$LoadingState value)? loading,
    TResult Function(_$SuccessState value)? success,
    TResult Function(_$PasswordVisibility value)? passwordVisibility,
    TResult Function(_$FailureState value)? failure,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class _$SuccessState implements AuthState {
  const factory _$SuccessState(
    final LoadingStatus l,
    final LoginModel loginModel,
  ) = _$$SuccessStateImpl;

  LoadingStatus get l;
  LoginModel get loginModel;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$$SuccessStateImplCopyWith<_$$SuccessStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$$PasswordVisibilityImplCopyWith<$Res> {
  factory _$$$PasswordVisibilityImplCopyWith(
    _$$PasswordVisibilityImpl value,
    $Res Function(_$$PasswordVisibilityImpl) then,
  ) = __$$$PasswordVisibilityImplCopyWithImpl<$Res>;
  @useResult
  $Res call({bool visible});
}

/// @nodoc
class __$$$PasswordVisibilityImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$$PasswordVisibilityImpl>
    implements _$$$PasswordVisibilityImplCopyWith<$Res> {
  __$$$PasswordVisibilityImplCopyWithImpl(
    _$$PasswordVisibilityImpl _value,
    $Res Function(_$$PasswordVisibilityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? visible = null}) {
    return _then(
      _$$PasswordVisibilityImpl(
        null == visible
            ? _value.visible
            : visible // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$$PasswordVisibilityImpl
    with DiagnosticableTreeMixin
    implements _$PasswordVisibility {
  const _$$PasswordVisibilityImpl(this.visible);

  @override
  final bool visible;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthState.passwordVisibility(visible: $visible)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AuthState.passwordVisibility'))
      ..add(DiagnosticsProperty('visible', visible));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$$PasswordVisibilityImpl &&
            (identical(other.visible, visible) || other.visible == visible));
  }

  @override
  int get hashCode => Object.hash(runtimeType, visible);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$$PasswordVisibilityImplCopyWith<_$$PasswordVisibilityImpl> get copyWith =>
      __$$$PasswordVisibilityImplCopyWithImpl<_$$PasswordVisibilityImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LoadingStatus l) loading,
    required TResult Function(LoadingStatus l, LoginModel loginModel) success,
    required TResult Function(bool visible) passwordVisibility,
    required TResult Function(LoadingStatus l, Failure failure) failure,
  }) {
    return passwordVisibility(visible);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LoadingStatus l)? loading,
    TResult? Function(LoadingStatus l, LoginModel loginModel)? success,
    TResult? Function(bool visible)? passwordVisibility,
    TResult? Function(LoadingStatus l, Failure failure)? failure,
  }) {
    return passwordVisibility?.call(visible);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LoadingStatus l)? loading,
    TResult Function(LoadingStatus l, LoginModel loginModel)? success,
    TResult Function(bool visible)? passwordVisibility,
    TResult Function(LoadingStatus l, Failure failure)? failure,
    required TResult orElse(),
  }) {
    if (passwordVisibility != null) {
      return passwordVisibility(visible);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_$LoadingState value) loading,
    required TResult Function(_$SuccessState value) success,
    required TResult Function(_$PasswordVisibility value) passwordVisibility,
    required TResult Function(_$FailureState value) failure,
  }) {
    return passwordVisibility(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_$LoadingState value)? loading,
    TResult? Function(_$SuccessState value)? success,
    TResult? Function(_$PasswordVisibility value)? passwordVisibility,
    TResult? Function(_$FailureState value)? failure,
  }) {
    return passwordVisibility?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_$LoadingState value)? loading,
    TResult Function(_$SuccessState value)? success,
    TResult Function(_$PasswordVisibility value)? passwordVisibility,
    TResult Function(_$FailureState value)? failure,
    required TResult orElse(),
  }) {
    if (passwordVisibility != null) {
      return passwordVisibility(this);
    }
    return orElse();
  }
}

abstract class _$PasswordVisibility implements AuthState {
  const factory _$PasswordVisibility(final bool visible) =
      _$$PasswordVisibilityImpl;

  bool get visible;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$$PasswordVisibilityImplCopyWith<_$$PasswordVisibilityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$$FailureStateImplCopyWith<$Res> {
  factory _$$$FailureStateImplCopyWith(
    _$$FailureStateImpl value,
    $Res Function(_$$FailureStateImpl) then,
  ) = __$$$FailureStateImplCopyWithImpl<$Res>;
  @useResult
  $Res call({LoadingStatus l, Failure failure});

  $FailureCopyWith<$Res> get failure;
}

/// @nodoc
class __$$$FailureStateImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$$FailureStateImpl>
    implements _$$$FailureStateImplCopyWith<$Res> {
  __$$$FailureStateImplCopyWithImpl(
    _$$FailureStateImpl _value,
    $Res Function(_$$FailureStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? l = null, Object? failure = null}) {
    return _then(
      _$$FailureStateImpl(
        null == l
            ? _value.l
            : l // ignore: cast_nullable_to_non_nullable
                  as LoadingStatus,
        null == failure
            ? _value.failure
            : failure // ignore: cast_nullable_to_non_nullable
                  as Failure,
      ),
    );
  }

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FailureCopyWith<$Res> get failure {
    return $FailureCopyWith<$Res>(_value.failure, (value) {
      return _then(_value.copyWith(failure: value));
    });
  }
}

/// @nodoc

class _$$FailureStateImpl
    with DiagnosticableTreeMixin
    implements _$FailureState {
  const _$$FailureStateImpl(this.l, this.failure);

  @override
  final LoadingStatus l;
  @override
  final Failure failure;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthState.failure(l: $l, failure: $failure)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AuthState.failure'))
      ..add(DiagnosticsProperty('l', l))
      ..add(DiagnosticsProperty('failure', failure));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$$FailureStateImpl &&
            (identical(other.l, l) || other.l == l) &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, l, failure);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$$FailureStateImplCopyWith<_$$FailureStateImpl> get copyWith =>
      __$$$FailureStateImplCopyWithImpl<_$$FailureStateImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LoadingStatus l) loading,
    required TResult Function(LoadingStatus l, LoginModel loginModel) success,
    required TResult Function(bool visible) passwordVisibility,
    required TResult Function(LoadingStatus l, Failure failure) failure,
  }) {
    return failure(l, this.failure);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LoadingStatus l)? loading,
    TResult? Function(LoadingStatus l, LoginModel loginModel)? success,
    TResult? Function(bool visible)? passwordVisibility,
    TResult? Function(LoadingStatus l, Failure failure)? failure,
  }) {
    return failure?.call(l, this.failure);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LoadingStatus l)? loading,
    TResult Function(LoadingStatus l, LoginModel loginModel)? success,
    TResult Function(bool visible)? passwordVisibility,
    TResult Function(LoadingStatus l, Failure failure)? failure,
    required TResult orElse(),
  }) {
    if (failure != null) {
      return failure(l, this.failure);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_$LoadingState value) loading,
    required TResult Function(_$SuccessState value) success,
    required TResult Function(_$PasswordVisibility value) passwordVisibility,
    required TResult Function(_$FailureState value) failure,
  }) {
    return failure(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_$LoadingState value)? loading,
    TResult? Function(_$SuccessState value)? success,
    TResult? Function(_$PasswordVisibility value)? passwordVisibility,
    TResult? Function(_$FailureState value)? failure,
  }) {
    return failure?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_$LoadingState value)? loading,
    TResult Function(_$SuccessState value)? success,
    TResult Function(_$PasswordVisibility value)? passwordVisibility,
    TResult Function(_$FailureState value)? failure,
    required TResult orElse(),
  }) {
    if (failure != null) {
      return failure(this);
    }
    return orElse();
  }
}

abstract class _$FailureState implements AuthState {
  const factory _$FailureState(final LoadingStatus l, final Failure failure) =
      _$$FailureStateImpl;

  LoadingStatus get l;
  Failure get failure;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$$FailureStateImplCopyWith<_$$FailureStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$AuthEvent {
  String? get userName => throw _privateConstructorUsedError;
  String? get password => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? userName, String? password) signIn,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? userName, String? password)? signIn,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? userName, String? password)? signIn,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_signIn value) signIn,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_signIn value)? signIn,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_signIn value)? signIn,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthEventCopyWith<AuthEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthEventCopyWith<$Res> {
  factory $AuthEventCopyWith(AuthEvent value, $Res Function(AuthEvent) then) =
      _$AuthEventCopyWithImpl<$Res, AuthEvent>;
  @useResult
  $Res call({String? userName, String? password});
}

/// @nodoc
class _$AuthEventCopyWithImpl<$Res, $Val extends AuthEvent>
    implements $AuthEventCopyWith<$Res> {
  _$AuthEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userName = freezed, Object? password = freezed}) {
    return _then(
      _value.copyWith(
            userName: freezed == userName
                ? _value.userName
                : userName // ignore: cast_nullable_to_non_nullable
                      as String?,
            password: freezed == password
                ? _value.password
                : password // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$signInImplCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$$signInImplCopyWith(
    _$signInImpl value,
    $Res Function(_$signInImpl) then,
  ) = __$$signInImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? userName, String? password});
}

/// @nodoc
class __$$signInImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$signInImpl>
    implements _$$signInImplCopyWith<$Res> {
  __$$signInImplCopyWithImpl(
    _$signInImpl _value,
    $Res Function(_$signInImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userName = freezed, Object? password = freezed}) {
    return _then(
      _$signInImpl(
        userName: freezed == userName
            ? _value.userName
            : userName // ignore: cast_nullable_to_non_nullable
                  as String?,
        password: freezed == password
            ? _value.password
            : password // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$signInImpl with DiagnosticableTreeMixin implements _signIn {
  const _$signInImpl({this.userName, this.password});

  @override
  final String? userName;
  @override
  final String? password;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthEvent.signIn(userName: $userName, password: $password)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AuthEvent.signIn'))
      ..add(DiagnosticsProperty('userName', userName))
      ..add(DiagnosticsProperty('password', password));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$signInImpl &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.password, password) ||
                other.password == password));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userName, password);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$signInImplCopyWith<_$signInImpl> get copyWith =>
      __$$signInImplCopyWithImpl<_$signInImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? userName, String? password) signIn,
  }) {
    return signIn(userName, password);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? userName, String? password)? signIn,
  }) {
    return signIn?.call(userName, password);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? userName, String? password)? signIn,
    required TResult orElse(),
  }) {
    if (signIn != null) {
      return signIn(userName, password);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_signIn value) signIn,
  }) {
    return signIn(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_signIn value)? signIn,
  }) {
    return signIn?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_signIn value)? signIn,
    required TResult orElse(),
  }) {
    if (signIn != null) {
      return signIn(this);
    }
    return orElse();
  }
}

abstract class _signIn implements AuthEvent {
  const factory _signIn({final String? userName, final String? password}) =
      _$signInImpl;

  @override
  String? get userName;
  @override
  String? get password;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$signInImplCopyWith<_$signInImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
