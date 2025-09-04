import 'package:freezed_annotation/freezed_annotation.dart';

part 'service_entity.freezed.dart';

@freezed
class ServiceEntity with _$ServiceEntity {
  const factory ServiceEntity({
    required int id,
    required String name,
    required String description,
    required String category,
    required double price,
    required String imageUrl,
    required double rating,
    required int reviewCount,
    required bool isAvailable,
  }) = _ServiceEntity;

  const ServiceEntity._();
}
