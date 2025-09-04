// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'services_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ServicesResponseModel {
  List<ServiceModel> get services => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get limit => throw _privateConstructorUsedError;
  bool get hasMore => throw _privateConstructorUsedError;

  /// Create a copy of ServicesResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ServicesResponseModelCopyWith<ServicesResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServicesResponseModelCopyWith<$Res> {
  factory $ServicesResponseModelCopyWith(ServicesResponseModel value,
          $Res Function(ServicesResponseModel) then) =
      _$ServicesResponseModelCopyWithImpl<$Res, ServicesResponseModel>;
  @useResult
  $Res call(
      {List<ServiceModel> services,
      int total,
      int page,
      int limit,
      bool hasMore});
}

/// @nodoc
class _$ServicesResponseModelCopyWithImpl<$Res,
        $Val extends ServicesResponseModel>
    implements $ServicesResponseModelCopyWith<$Res> {
  _$ServicesResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ServicesResponseModel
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
              as List<ServiceModel>,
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
abstract class _$$ServicesResponseModelImplCopyWith<$Res>
    implements $ServicesResponseModelCopyWith<$Res> {
  factory _$$ServicesResponseModelImplCopyWith(
          _$ServicesResponseModelImpl value,
          $Res Function(_$ServicesResponseModelImpl) then) =
      __$$ServicesResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<ServiceModel> services,
      int total,
      int page,
      int limit,
      bool hasMore});
}

/// @nodoc
class __$$ServicesResponseModelImplCopyWithImpl<$Res>
    extends _$ServicesResponseModelCopyWithImpl<$Res,
        _$ServicesResponseModelImpl>
    implements _$$ServicesResponseModelImplCopyWith<$Res> {
  __$$ServicesResponseModelImplCopyWithImpl(_$ServicesResponseModelImpl _value,
      $Res Function(_$ServicesResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ServicesResponseModel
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
    return _then(_$ServicesResponseModelImpl(
      services: null == services
          ? _value._services
          : services // ignore: cast_nullable_to_non_nullable
              as List<ServiceModel>,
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

class _$ServicesResponseModelImpl extends _ServicesResponseModel {
  const _$ServicesResponseModelImpl(
      {required final List<ServiceModel> services,
      required this.total,
      required this.page,
      required this.limit,
      required this.hasMore})
      : _services = services,
        super._();

  final List<ServiceModel> _services;
  @override
  List<ServiceModel> get services {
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
    return 'ServicesResponseModel(services: $services, total: $total, page: $page, limit: $limit, hasMore: $hasMore)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServicesResponseModelImpl &&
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

  /// Create a copy of ServicesResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServicesResponseModelImplCopyWith<_$ServicesResponseModelImpl>
      get copyWith => __$$ServicesResponseModelImplCopyWithImpl<
          _$ServicesResponseModelImpl>(this, _$identity);
}

abstract class _ServicesResponseModel extends ServicesResponseModel {
  const factory _ServicesResponseModel(
      {required final List<ServiceModel> services,
      required final int total,
      required final int page,
      required final int limit,
      required final bool hasMore}) = _$ServicesResponseModelImpl;
  const _ServicesResponseModel._() : super._();

  @override
  List<ServiceModel> get services;
  @override
  int get total;
  @override
  int get page;
  @override
  int get limit;
  @override
  bool get hasMore;

  /// Create a copy of ServicesResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServicesResponseModelImplCopyWith<_$ServicesResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
