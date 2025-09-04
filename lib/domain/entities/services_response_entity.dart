import 'package:freezed_annotation/freezed_annotation.dart';
import 'service_entity.dart';

part 'services_response_entity.freezed.dart';

@freezed
class ServicesResponseEntity with _$ServicesResponseEntity {
  const factory ServicesResponseEntity({
    required List<ServiceEntity> services,
    required int total,
    required int page,
    required int limit,
    required bool hasMore,
  }) = _ServicesResponseEntity;

  const ServicesResponseEntity._();
}
