import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/services_response_entity.dart';
import 'service_model.dart';

part 'services_response_model.freezed.dart';

@freezed
class ServicesResponseModel with _$ServicesResponseModel {
  const factory ServicesResponseModel({
    required List<ServiceModel> services,
    required int total,
    required int page,
    required int limit,
    required bool hasMore,
  }) = _ServicesResponseModel;

  const ServicesResponseModel._();

  ServicesResponseEntity toEntity() {
    return ServicesResponseEntity(
      services: services.map((model) => model.toEntity()).toList(),
      total: total,
      page: page,
      limit: limit,
      hasMore: hasMore,
    );
  }

  factory ServicesResponseModel.fromEntity(ServicesResponseEntity entity) {
    return ServicesResponseModel(
      services: entity.services.map((entity) => ServiceModel.fromEntity(entity)).toList(),
      total: entity.total,
      page: entity.page,
      limit: entity.limit,
      hasMore: entity.hasMore,
    );
  }
}
