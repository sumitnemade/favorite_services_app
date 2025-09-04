// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'services_response_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ServicesResponseEntity {
  List<ServiceEntity> get services => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get limit => throw _privateConstructorUsedError;
  bool get hasMore => throw _privateConstructorUsedError;

  /// Create a copy of ServicesResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ServicesResponseEntityCopyWith<ServicesResponseEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServicesResponseEntityCopyWith<$Res> {
  factory $ServicesResponseEntityCopyWith(ServicesResponseEntity value,
          $Res Function(ServicesResponseEntity) then) =
      _$ServicesResponseEntityCopyWithImpl<$Res, ServicesResponseEntity>;
  @useResult
  $Res call(
      {List<ServiceEntity> services,
      int total,
      int page,
      int limit,
      bool hasMore});
}

/// @nodoc
class _$ServicesResponseEntityCopyWithImpl<$Res,
        $Val extends ServicesResponseEntity>
    implements $ServicesResponseEntityCopyWith<$Res> {
  _$ServicesResponseEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ServicesResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? services = null,
    Object? total = null,
    Object? page = null,
    Object? limit = null,
    Object? hasMore = null,
  }) {
    return _then(_value.copyWith(
      services: null == services
          ? _value.services
          : services // ignore: cast_nullable_to_non_nullable
              as List<ServiceEntity>,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      limit: null == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int,
      hasMore: null == hasMore
          ? _value.hasMore
          : hasMore // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ServicesResponseEntityImplCopyWith<$Res>
    implements $ServicesResponseEntityCopyWith<$Res> {
  factory _$$ServicesResponseEntityImplCopyWith(
          _$ServicesResponseEntityImpl value,
          $Res Function(_$ServicesResponseEntityImpl) then) =
      __$$ServicesResponseEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<ServiceEntity> services,
      int total,
      int page,
      int limit,
      bool hasMore});
}

/// @nodoc
class __$$ServicesResponseEntityImplCopyWithImpl<$Res>
    extends _$ServicesResponseEntityCopyWithImpl<$Res,
        _$ServicesResponseEntityImpl>
    implements _$$ServicesResponseEntityImplCopyWith<$Res> {
  __$$ServicesResponseEntityImplCopyWithImpl(
      _$ServicesResponseEntityImpl _value,
      $Res Function(_$ServicesResponseEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of ServicesResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? services = null,
    Object? total = null,
    Object? page = null,
    Object? limit = null,
    Object? hasMore = null,
  }) {
    return _then(_$ServicesResponseEntityImpl(
      services: null == services
          ? _value._services
          : services // ignore: cast_nullable_to_non_nullable
              as List<ServiceEntity>,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      limit: null == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int,
      hasMore: null == hasMore
          ? _value.hasMore
          : hasMore // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$ServicesResponseEntityImpl extends _ServicesResponseEntity {
  const _$ServicesResponseEntityImpl(
      {required final List<ServiceEntity> services,
      required this.total,
      required this.page,
      required this.limit,
      required this.hasMore})
      : _services = services,
        super._();

  final List<ServiceEntity> _services;
  @override
  List<ServiceEntity> get services {
    if (_services is EqualUnmodifiableListView) return _services;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_services);
  }

  @override
  final int total;
  @override
  final int page;
  @override
  final int limit;
  @override
  final bool hasMore;

  @override
  String toString() {
    return 'ServicesResponseEntity(services: $services, total: $total, page: $page, limit: $limit, hasMore: $hasMore)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServicesResponseEntityImpl &&
            const DeepCollectionEquality().equals(other._services, _services) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.hasMore, hasMore) || other.hasMore == hasMore));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_services),
      total,
      page,
      limit,
      hasMore);

  /// Create a copy of ServicesResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServicesResponseEntityImplCopyWith<_$ServicesResponseEntityImpl>
      get copyWith => __$$ServicesResponseEntityImplCopyWithImpl<
          _$ServicesResponseEntityImpl>(this, _$identity);
}

abstract class _ServicesResponseEntity extends ServicesResponseEntity {
  const factory _ServicesResponseEntity(
      {required final List<ServiceEntity> services,
      required final int total,
      required final int page,
      required final int limit,
      required final bool hasMore}) = _$ServicesResponseEntityImpl;
  const _ServicesResponseEntity._() : super._();

  @override
  List<ServiceEntity> get services;
  @override
  int get total;
  @override
  int get page;
  @override
  int get limit;
  @override
  bool get hasMore;

  /// Create a copy of ServicesResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServicesResponseEntityImplCopyWith<_$ServicesResponseEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
