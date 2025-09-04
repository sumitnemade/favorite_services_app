import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';
import '../../domain/entities/service_entity.dart';

part 'service_model.freezed.dart';
part 'service_model.g.dart';

@freezed
@HiveType(typeId: 0)
class ServiceModel with _$ServiceModel {
  const factory ServiceModel({
    @HiveField(0) required int id,
    @HiveField(1) required String name,
    @HiveField(2) required String description,
    @HiveField(3) required String category,
    @HiveField(4) required double price,
    @HiveField(5) required String imageUrl,
    @HiveField(6) required double rating,
    @HiveField(7) required int reviewCount,
    @HiveField(8) required bool isAvailable,
  }) = _ServiceModel;

  const ServiceModel._();

  ServiceEntity toEntity() {
    return ServiceEntity(
      id: id,
      name: name,
      description: description,
      category: category,
      price: price,
      imageUrl: imageUrl,
      rating: rating,
      reviewCount: reviewCount,
      isAvailable: isAvailable,
    );
  }

  factory ServiceModel.fromEntity(ServiceEntity entity) {
    return ServiceModel(
      id: entity.id,
      name: entity.name,
      description: entity.description,
      category: entity.category,
      price: entity.price,
      imageUrl: entity.imageUrl,
      rating: entity.rating,
      reviewCount: entity.reviewCount,
      isAvailable: entity.isAvailable,
    );
  }
}
