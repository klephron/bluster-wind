// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'data_error.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$DataError {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() noData,
    required TResult Function(
            NetworkError? networkError, NetworkResponse? networkResponse)
        network,
    required TResult Function(dynamic object, StackTrace? stackTrace) other,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? noData,
    TResult? Function(
            NetworkError? networkError, NetworkResponse? networkResponse)?
        network,
    TResult? Function(dynamic object, StackTrace? stackTrace)? other,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? noData,
    TResult Function(
            NetworkError? networkError, NetworkResponse? networkResponse)?
        network,
    TResult Function(dynamic object, StackTrace? stackTrace)? other,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ErrorNoData value) noData,
    required TResult Function(_ErrorNetwork value) network,
    required TResult Function(_ErrorOther value) other,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ErrorNoData value)? noData,
    TResult? Function(_ErrorNetwork value)? network,
    TResult? Function(_ErrorOther value)? other,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ErrorNoData value)? noData,
    TResult Function(_ErrorNetwork value)? network,
    TResult Function(_ErrorOther value)? other,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DataErrorCopyWith<$Res> {
  factory $DataErrorCopyWith(DataError value, $Res Function(DataError) then) =
      _$DataErrorCopyWithImpl<$Res, DataError>;
}

/// @nodoc
class _$DataErrorCopyWithImpl<$Res, $Val extends DataError>
    implements $DataErrorCopyWith<$Res> {
  _$DataErrorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$ErrorNoDataImplCopyWith<$Res> {
  factory _$$ErrorNoDataImplCopyWith(
          _$ErrorNoDataImpl value, $Res Function(_$ErrorNoDataImpl) then) =
      __$$ErrorNoDataImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ErrorNoDataImplCopyWithImpl<$Res>
    extends _$DataErrorCopyWithImpl<$Res, _$ErrorNoDataImpl>
    implements _$$ErrorNoDataImplCopyWith<$Res> {
  __$$ErrorNoDataImplCopyWithImpl(
      _$ErrorNoDataImpl _value, $Res Function(_$ErrorNoDataImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ErrorNoDataImpl implements _ErrorNoData {
  _$ErrorNoDataImpl();

  @override
  String toString() {
    return 'DataError.noData()';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ErrorNoDataImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() noData,
    required TResult Function(
            NetworkError? networkError, NetworkResponse? networkResponse)
        network,
    required TResult Function(dynamic object, StackTrace? stackTrace) other,
  }) {
    return noData();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? noData,
    TResult? Function(
            NetworkError? networkError, NetworkResponse? networkResponse)?
        network,
    TResult? Function(dynamic object, StackTrace? stackTrace)? other,
  }) {
    return noData?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? noData,
    TResult Function(
            NetworkError? networkError, NetworkResponse? networkResponse)?
        network,
    TResult Function(dynamic object, StackTrace? stackTrace)? other,
    required TResult orElse(),
  }) {
    if (noData != null) {
      return noData();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ErrorNoData value) noData,
    required TResult Function(_ErrorNetwork value) network,
    required TResult Function(_ErrorOther value) other,
  }) {
    return noData(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ErrorNoData value)? noData,
    TResult? Function(_ErrorNetwork value)? network,
    TResult? Function(_ErrorOther value)? other,
  }) {
    return noData?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ErrorNoData value)? noData,
    TResult Function(_ErrorNetwork value)? network,
    TResult Function(_ErrorOther value)? other,
    required TResult orElse(),
  }) {
    if (noData != null) {
      return noData(this);
    }
    return orElse();
  }
}

abstract class _ErrorNoData implements DataError {
  factory _ErrorNoData() = _$ErrorNoDataImpl;
}

/// @nodoc
abstract class _$$ErrorNetworkImplCopyWith<$Res> {
  factory _$$ErrorNetworkImplCopyWith(
          _$ErrorNetworkImpl value, $Res Function(_$ErrorNetworkImpl) then) =
      __$$ErrorNetworkImplCopyWithImpl<$Res>;
  @useResult
  $Res call({NetworkError? networkError, NetworkResponse? networkResponse});

  $NetworkErrorCopyWith<$Res>? get networkError;
}

/// @nodoc
class __$$ErrorNetworkImplCopyWithImpl<$Res>
    extends _$DataErrorCopyWithImpl<$Res, _$ErrorNetworkImpl>
    implements _$$ErrorNetworkImplCopyWith<$Res> {
  __$$ErrorNetworkImplCopyWithImpl(
      _$ErrorNetworkImpl _value, $Res Function(_$ErrorNetworkImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? networkError = freezed,
    Object? networkResponse = freezed,
  }) {
    return _then(_$ErrorNetworkImpl(
      networkError: freezed == networkError
          ? _value.networkError
          : networkError // ignore: cast_nullable_to_non_nullable
              as NetworkError?,
      networkResponse: freezed == networkResponse
          ? _value.networkResponse
          : networkResponse // ignore: cast_nullable_to_non_nullable
              as NetworkResponse?,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $NetworkErrorCopyWith<$Res>? get networkError {
    if (_value.networkError == null) {
      return null;
    }

    return $NetworkErrorCopyWith<$Res>(_value.networkError!, (value) {
      return _then(_value.copyWith(networkError: value));
    });
  }
}

/// @nodoc

class _$ErrorNetworkImpl implements _ErrorNetwork {
  _$ErrorNetworkImpl({this.networkError, this.networkResponse});

  @override
  final NetworkError? networkError;
  @override
  final NetworkResponse? networkResponse;

  @override
  String toString() {
    return 'DataError.network(networkError: $networkError, networkResponse: $networkResponse)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorNetworkImpl &&
            (identical(other.networkError, networkError) ||
                other.networkError == networkError) &&
            (identical(other.networkResponse, networkResponse) ||
                other.networkResponse == networkResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, networkError, networkResponse);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorNetworkImplCopyWith<_$ErrorNetworkImpl> get copyWith =>
      __$$ErrorNetworkImplCopyWithImpl<_$ErrorNetworkImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() noData,
    required TResult Function(
            NetworkError? networkError, NetworkResponse? networkResponse)
        network,
    required TResult Function(dynamic object, StackTrace? stackTrace) other,
  }) {
    return network(networkError, networkResponse);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? noData,
    TResult? Function(
            NetworkError? networkError, NetworkResponse? networkResponse)?
        network,
    TResult? Function(dynamic object, StackTrace? stackTrace)? other,
  }) {
    return network?.call(networkError, networkResponse);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? noData,
    TResult Function(
            NetworkError? networkError, NetworkResponse? networkResponse)?
        network,
    TResult Function(dynamic object, StackTrace? stackTrace)? other,
    required TResult orElse(),
  }) {
    if (network != null) {
      return network(networkError, networkResponse);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ErrorNoData value) noData,
    required TResult Function(_ErrorNetwork value) network,
    required TResult Function(_ErrorOther value) other,
  }) {
    return network(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ErrorNoData value)? noData,
    TResult? Function(_ErrorNetwork value)? network,
    TResult? Function(_ErrorOther value)? other,
  }) {
    return network?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ErrorNoData value)? noData,
    TResult Function(_ErrorNetwork value)? network,
    TResult Function(_ErrorOther value)? other,
    required TResult orElse(),
  }) {
    if (network != null) {
      return network(this);
    }
    return orElse();
  }
}

abstract class _ErrorNetwork implements DataError {
  factory _ErrorNetwork(
      {final NetworkError? networkError,
      final NetworkResponse? networkResponse}) = _$ErrorNetworkImpl;

  NetworkError? get networkError;
  NetworkResponse? get networkResponse;
  @JsonKey(ignore: true)
  _$$ErrorNetworkImplCopyWith<_$ErrorNetworkImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ErrorOtherImplCopyWith<$Res> {
  factory _$$ErrorOtherImplCopyWith(
          _$ErrorOtherImpl value, $Res Function(_$ErrorOtherImpl) then) =
      __$$ErrorOtherImplCopyWithImpl<$Res>;
  @useResult
  $Res call({dynamic object, StackTrace? stackTrace});
}

/// @nodoc
class __$$ErrorOtherImplCopyWithImpl<$Res>
    extends _$DataErrorCopyWithImpl<$Res, _$ErrorOtherImpl>
    implements _$$ErrorOtherImplCopyWith<$Res> {
  __$$ErrorOtherImplCopyWithImpl(
      _$ErrorOtherImpl _value, $Res Function(_$ErrorOtherImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? object = freezed,
    Object? stackTrace = freezed,
  }) {
    return _then(_$ErrorOtherImpl(
      object: freezed == object
          ? _value.object
          : object // ignore: cast_nullable_to_non_nullable
              as dynamic,
      stackTrace: freezed == stackTrace
          ? _value.stackTrace
          : stackTrace // ignore: cast_nullable_to_non_nullable
              as StackTrace?,
    ));
  }
}

/// @nodoc

class _$ErrorOtherImpl implements _ErrorOther {
  _$ErrorOtherImpl({this.object, this.stackTrace});

  @override
  final dynamic object;
  @override
  final StackTrace? stackTrace;

  @override
  String toString() {
    return 'DataError.other(object: $object, stackTrace: $stackTrace)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorOtherImpl &&
            const DeepCollectionEquality().equals(other.object, object) &&
            (identical(other.stackTrace, stackTrace) ||
                other.stackTrace == stackTrace));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(object), stackTrace);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorOtherImplCopyWith<_$ErrorOtherImpl> get copyWith =>
      __$$ErrorOtherImplCopyWithImpl<_$ErrorOtherImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() noData,
    required TResult Function(
            NetworkError? networkError, NetworkResponse? networkResponse)
        network,
    required TResult Function(dynamic object, StackTrace? stackTrace) other,
  }) {
    return other(object, stackTrace);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? noData,
    TResult? Function(
            NetworkError? networkError, NetworkResponse? networkResponse)?
        network,
    TResult? Function(dynamic object, StackTrace? stackTrace)? other,
  }) {
    return other?.call(object, stackTrace);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? noData,
    TResult Function(
            NetworkError? networkError, NetworkResponse? networkResponse)?
        network,
    TResult Function(dynamic object, StackTrace? stackTrace)? other,
    required TResult orElse(),
  }) {
    if (other != null) {
      return other(object, stackTrace);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ErrorNoData value) noData,
    required TResult Function(_ErrorNetwork value) network,
    required TResult Function(_ErrorOther value) other,
  }) {
    return other(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ErrorNoData value)? noData,
    TResult? Function(_ErrorNetwork value)? network,
    TResult? Function(_ErrorOther value)? other,
  }) {
    return other?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ErrorNoData value)? noData,
    TResult Function(_ErrorNetwork value)? network,
    TResult Function(_ErrorOther value)? other,
    required TResult orElse(),
  }) {
    if (other != null) {
      return other(this);
    }
    return orElse();
  }
}

abstract class _ErrorOther implements DataError {
  factory _ErrorOther({final dynamic object, final StackTrace? stackTrace}) =
      _$ErrorOtherImpl;

  dynamic get object;
  StackTrace? get stackTrace;
  @JsonKey(ignore: true)
  _$$ErrorOtherImplCopyWith<_$ErrorOtherImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
