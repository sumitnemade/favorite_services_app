import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/service_entity.dart';

part 'services_state.freezed.dart';

@freezed
class ServicesState with _$ServicesState {
  const factory ServicesState.initial() = ServicesInitial;
  
  const factory ServicesState.loading() = ServicesLoading;
  
  const factory ServicesState.loaded({
    required List<ServiceEntity> services,
    required List<ServiceEntity> favoriteServices,
    required int currentTab,
    required bool hasMore,
    @Default(false) bool isLoadingMore,
    String? error,
  }) = ServicesLoaded;
  
  const factory ServicesState.error(String message) = ServicesError;
}
