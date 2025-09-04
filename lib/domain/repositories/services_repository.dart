import 'package:get_it_lazyload/get_it_lazyload.dart';

import '../../core/di/injection_container.dart';
import '../../data/datasources/services_local_datasource.dart';
import '../../data/datasources/services_remote_datasource.dart';
import '../../data/repositories/services_repository_impl.dart';
import '../entities/services_response_entity.dart';

abstract class ServicesRepository {
  Future<ServicesResponseEntity> getServices({int page = 1, int limit = 20});

  Future<List<int>> getFavoriteIds();

  Future<void> addToFavorites(int serviceId);

  Future<void> removeFromFavorites(int serviceId);

  Future<bool> isFavorite(int serviceId);

  static ServicesRepository get() {
    return getIt.getOrRegister<ServicesRepository>(
      () => ServicesRepositoryImpl(
        ServicesRemoteDataSource.get(),
        ServicesLocalDataSource.get(),
      ),
      RegisterAs.lazySingleton,
    );
  }
}
