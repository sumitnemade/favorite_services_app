import '../../domain/entities/services_response_entity.dart';
import '../../domain/repositories/services_repository.dart';
import '../datasources/services_remote_datasource.dart';
import '../datasources/services_local_datasource.dart';

class ServicesRepositoryImpl implements ServicesRepository {
  final ServicesRemoteDataSource _remoteDataSource;
  final ServicesLocalDataSource _localDataSource;

  ServicesRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Future<ServicesResponseEntity> getServices({
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _remoteDataSource.getServices(
        page: page,
        limit: limit,
      );
      return response.toEntity();
    } catch (e) {
      throw Exception('Failed to load services: $e');
    }
  }

  @override
  Future<List<int>> getFavoriteIds() async {
    return await _localDataSource.getFavoriteIds();
  }

  @override
  Future<void> addToFavorites(int serviceId) async {
    await _localDataSource.addToFavorites(serviceId);
  }

  @override
  Future<void> removeFromFavorites(int serviceId) async {
    await _localDataSource.removeFromFavorites(serviceId);
  }

  @override
  Future<bool> isFavorite(int serviceId) async {
    return await _localDataSource.isFavorite(serviceId);
  }
}
