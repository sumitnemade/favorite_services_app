// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'services_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ServicesState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            List<ServiceEntity> services,
            List<ServiceEntity> favoriteServices,
            int currentTab,
            bool hasMore,
            bool isLoadingMore,
            String? error)
        loaded,
    required TResult Function(String message) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            List<ServiceEntity> services,
            List<ServiceEntity> favoriteServices,
            int currentTab,
            bool hasMore,
            bool isLoadingMore,
            String? error)?
        loaded,
    TResult? Function(String message)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
            List<ServiceEntity> services,
            List<ServiceEntity> favoriteServices,
            int currentTab,
            bool hasMore,
            bool isLoadingMore,
            String? error)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ServicesInitial value) initial,
    required TResult Function(ServicesLoading value) loading,
    required TResult Function(ServicesLoaded value) loaded,
    required TResult Function(ServicesError value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ServicesInitial value)? initial,
    TResult? Function(ServicesLoading value)? loading,
    TResult? Function(ServicesLoaded value)? loaded,
    TResult? Function(ServicesError value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ServicesInitial value)? initial,
    TResult Function(ServicesLoading value)? loading,
    TResult Function(ServicesLoaded value)? loaded,
    TResult Function(ServicesError value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServicesStateCopyWith<$Res> {
  factory $ServicesStateCopyWith(
          ServicesState value, $Res Function(ServicesState) then) =
      _$ServicesStateCopyWithImpl<$Res, ServicesState>;
}

/// @nodoc
class _$ServicesStateCopyWithImpl<$Res, $Val extends ServicesState>
    implements $ServicesStateCopyWith<$Res> {
  _$ServicesStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ServicesState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$ServicesInitialImplCopyWith<$Res> {
  factory _$$ServicesInitialImplCopyWith(_$ServicesInitialImpl value,
          $Res Function(_$ServicesInitialImpl) then) =
      __$$ServicesInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ServicesInitialImplCopyWithImpl<$Res>
    extends _$ServicesStateCopyWithImpl<$Res, _$ServicesInitialImpl>
    implements _$$ServicesInitialImplCopyWith<$Res> {
  __$$ServicesInitialImplCopyWithImpl(
      _$ServicesInitialImpl _value, $Res Function(_$ServicesInitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of ServicesState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ServicesInitialImpl implements ServicesInitial {
  const _$ServicesInitialImpl();

  @override
  String toString() {
    return 'ServicesState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ServicesInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            List<ServiceEntity> services,
            List<ServiceEntity> favoriteServices,
            int currentTab,
            bool hasMore,
            bool isLoadingMore,
            String? error)
        loaded,
    required TResult Function(String message) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            List<ServiceEntity> services,
            List<ServiceEntity> favoriteServices,
            int currentTab,
            bool hasMore,
            bool isLoadingMore,
            String? error)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
            List<ServiceEntity> services,
            List<ServiceEntity> favoriteServices,
            int currentTab,
            bool hasMore,
            bool isLoadingMore,
            String? error)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ServicesInitial value) initial,
    required TResult Function(ServicesLoading value) loading,
    required TResult Function(ServicesLoaded value) loaded,
    required TResult Function(ServicesError value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ServicesInitial value)? initial,
    TResult? Function(ServicesLoading value)? loading,
    TResult? Function(ServicesLoaded value)? loaded,
    TResult? Function(ServicesError value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ServicesInitial value)? initial,
    TResult Function(ServicesLoading value)? loading,
    TResult Function(ServicesLoaded value)? loaded,
    TResult Function(ServicesError value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class ServicesInitial implements ServicesState {
  const factory ServicesInitial() = _$ServicesInitialImpl;
}

/// @nodoc
abstract class _$$ServicesLoadingImplCopyWith<$Res> {
  factory _$$ServicesLoadingImplCopyWith(_$ServicesLoadingImpl value,
          $Res Function(_$ServicesLoadingImpl) then) =
      __$$ServicesLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ServicesLoadingImplCopyWithImpl<$Res>
    extends _$ServicesStateCopyWithImpl<$Res, _$ServicesLoadingImpl>
    implements _$$ServicesLoadingImplCopyWith<$Res> {
  __$$ServicesLoadingImplCopyWithImpl(
      _$ServicesLoadingImpl _value, $Res Function(_$ServicesLoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of ServicesState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ServicesLoadingImpl implements ServicesLoading {
  const _$ServicesLoadingImpl();

  @override
  String toString() {
    return 'ServicesState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ServicesLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            List<ServiceEntity> services,
            List<ServiceEntity> favoriteServices,
            int currentTab,
            bool hasMore,
            bool isLoadingMore,
            String? error)
        loaded,
    required TResult Function(String message) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            List<ServiceEntity> services,
            List<ServiceEntity> favoriteServices,
            int currentTab,
            bool hasMore,
            bool isLoadingMore,
            String? error)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
            List<ServiceEntity> services,
            List<ServiceEntity> favoriteServices,
            int currentTab,
            bool hasMore,
            bool isLoadingMore,
            String? error)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ServicesInitial value) initial,
    required TResult Function(ServicesLoading value) loading,
    required TResult Function(ServicesLoaded value) loaded,
    required TResult Function(ServicesError value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ServicesInitial value)? initial,
    TResult? Function(ServicesLoading value)? loading,
    TResult? Function(ServicesLoaded value)? loaded,
    TResult? Function(ServicesError value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ServicesInitial value)? initial,
    TResult Function(ServicesLoading value)? loading,
    TResult Function(ServicesLoaded value)? loaded,
    TResult Function(ServicesError value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class ServicesLoading implements ServicesState {
  const factory ServicesLoading() = _$ServicesLoadingImpl;
}

/// @nodoc
abstract class _$$ServicesLoadedImplCopyWith<$Res> {
  factory _$$ServicesLoadedImplCopyWith(_$ServicesLoadedImpl value,
          $Res Function(_$ServicesLoadedImpl) then) =
      __$$ServicesLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {List<ServiceEntity> services,
      List<ServiceEntity> favoriteServices,
      int currentTab,
      bool hasMore,
      bool isLoadingMore,
      String? error});
}

/// @nodoc
class __$$ServicesLoadedImplCopyWithImpl<$Res>
    extends _$ServicesStateCopyWithImpl<$Res, _$ServicesLoadedImpl>
    implements _$$ServicesLoadedImplCopyWith<$Res> {
  __$$ServicesLoadedImplCopyWithImpl(
      _$ServicesLoadedImpl _value, $Res Function(_$ServicesLoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of ServicesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? services = null,
    Object? favoriteServices = null,
    Object? currentTab = null,
    Object? hasMore = null,
    Object? isLoadingMore = null,
    Object? error = freezed,
  }) {
    return _then(_$ServicesLoadedImpl(
      services: null == services
          ? _value._services
          : services // ignore: cast_nullable_to_non_nullable
              as List<ServiceEntity>,
      favoriteServices: null == favoriteServices
          ? _value._favoriteServices
          : favoriteServices // ignore: cast_nullable_to_non_nullable
              as List<ServiceEntity>,
      currentTab: null == currentTab
          ? _value.currentTab
          : currentTab // ignore: cast_nullable_to_non_nullable
              as int,
      hasMore: null == hasMore
          ? _value.hasMore
          : hasMore // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingMore: null == isLoadingMore
          ? _value.isLoadingMore
          : isLoadingMore // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$ServicesLoadedImpl implements ServicesLoaded {
  const _$ServicesLoadedImpl(
      {required final List<ServiceEntity> services,
      required final List<ServiceEntity> favoriteServices,
      required this.currentTab,
      required this.hasMore,
      this.isLoadingMore = false,
      this.error})
      : _services = services,
        _favoriteServices = favoriteServices;

  final List<ServiceEntity> _services;
  @override
  List<ServiceEntity> get services {
    if (_services is EqualUnmodifiableListView) return _services;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_services);
  }

  final List<ServiceEntity> _favoriteServices;
  @override
  List<ServiceEntity> get favoriteServices {
    if (_favoriteServices is EqualUnmodifiableListView)
      return _favoriteServices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_favoriteServices);
  }

  @override
  final int currentTab;
  @override
  final bool hasMore;
  @override
  @JsonKey()
  final bool isLoadingMore;
  @override
  final String? error;

  @override
  String toString() {
    return 'ServicesState.loaded(services: $services, favoriteServices: $favoriteServices, currentTab: $currentTab, hasMore: $hasMore, isLoadingMore: $isLoadingMore, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServicesLoadedImpl &&
            const DeepCollectionEquality().equals(other._services, _services) &&
            const DeepCollectionEquality()
                .equals(other._favoriteServices, _favoriteServices) &&
            (identical(other.currentTab, currentTab) ||
                other.currentTab == currentTab) &&
            (identical(other.hasMore, hasMore) || other.hasMore == hasMore) &&
            (identical(other.isLoadingMore, isLoadingMore) ||
                other.isLoadingMore == isLoadingMore) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_services),
      const DeepCollectionEquality().hash(_favoriteServices),
      currentTab,
      hasMore,
      isLoadingMore,
      error);

  /// Create a copy of ServicesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServicesLoadedImplCopyWith<_$ServicesLoadedImpl> get copyWith =>
      __$$ServicesLoadedImplCopyWithImpl<_$ServicesLoadedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            List<ServiceEntity> services,
            List<ServiceEntity> favoriteServices,
            int currentTab,
            bool hasMore,
            bool isLoadingMore,
            String? error)
        loaded,
    required TResult Function(String message) error,
  }) {
    return loaded(services, favoriteServices, currentTab, hasMore,
        isLoadingMore, this.error);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            List<ServiceEntity> services,
            List<ServiceEntity> favoriteServices,
            int currentTab,
            bool hasMore,
            bool isLoadingMore,
            String? error)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    return loaded?.call(services, favoriteServices, currentTab, hasMore,
        isLoadingMore, this.error);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
            List<ServiceEntity> services,
            List<ServiceEntity> favoriteServices,
            int currentTab,
            bool hasMore,
            bool isLoadingMore,
            String? error)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(services, favoriteServices, currentTab, hasMore,
          isLoadingMore, this.error);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ServicesInitial value) initial,
    required TResult Function(ServicesLoading value) loading,
    required TResult Function(ServicesLoaded value) loaded,
    required TResult Function(ServicesError value) error,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ServicesInitial value)? initial,
    TResult? Function(ServicesLoading value)? loading,
    TResult? Function(ServicesLoaded value)? loaded,
    TResult? Function(ServicesError value)? error,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ServicesInitial value)? initial,
    TResult Function(ServicesLoading value)? loading,
    TResult Function(ServicesLoaded value)? loaded,
    TResult Function(ServicesError value)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class ServicesLoaded implements ServicesState {
  const factory ServicesLoaded(
      {required final List<ServiceEntity> services,
      required final List<ServiceEntity> favoriteServices,
      required final int currentTab,
      required final bool hasMore,
      final bool isLoadingMore,
      final String? error}) = _$ServicesLoadedImpl;

  List<ServiceEntity> get services;
  List<ServiceEntity> get favoriteServices;
  int get currentTab;
  bool get hasMore;
  bool get isLoadingMore;
  String? get error;

  /// Create a copy of ServicesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServicesLoadedImplCopyWith<_$ServicesLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ServicesErrorImplCopyWith<$Res> {
  factory _$$ServicesErrorImplCopyWith(
          _$ServicesErrorImpl value, $Res Function(_$ServicesErrorImpl) then) =
      __$$ServicesErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$ServicesErrorImplCopyWithImpl<$Res>
    extends _$ServicesStateCopyWithImpl<$Res, _$ServicesErrorImpl>
    implements _$$ServicesErrorImplCopyWith<$Res> {
  __$$ServicesErrorImplCopyWithImpl(
      _$ServicesErrorImpl _value, $Res Function(_$ServicesErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of ServicesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$ServicesErrorImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ServicesErrorImpl implements ServicesError {
  const _$ServicesErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'ServicesState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServicesErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of ServicesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServicesErrorImplCopyWith<_$ServicesErrorImpl> get copyWith =>
      __$$ServicesErrorImplCopyWithImpl<_$ServicesErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            List<ServiceEntity> services,
            List<ServiceEntity> favoriteServices,
            int currentTab,
            bool hasMore,
            bool isLoadingMore,
            String? error)
        loaded,
    required TResult Function(String message) error,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            List<ServiceEntity> services,
            List<ServiceEntity> favoriteServices,
            int currentTab,
            bool hasMore,
            bool isLoadingMore,
            String? error)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
            List<ServiceEntity> services,
            List<ServiceEntity> favoriteServices,
            int currentTab,
            bool hasMore,
            bool isLoadingMore,
            String? error)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ServicesInitial value) initial,
    required TResult Function(ServicesLoading value) loading,
    required TResult Function(ServicesLoaded value) loaded,
    required TResult Function(ServicesError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ServicesInitial value)? initial,
    TResult? Function(ServicesLoading value)? loading,
    TResult? Function(ServicesLoaded value)? loaded,
    TResult? Function(ServicesError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ServicesInitial value)? initial,
    TResult Function(ServicesLoading value)? loading,
    TResult Function(ServicesLoaded value)? loaded,
    TResult Function(ServicesError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class ServicesError implements ServicesState {
  const factory ServicesError(final String message) = _$ServicesErrorImpl;

  String get message;

  /// Create a copy of ServicesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServicesErrorImplCopyWith<_$ServicesErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
