import 'package:get_it_lazyload/get_it_lazyload.dart';

import '../../core/di/injection_container.dart';
import '../repositories/services_repository.dart';

class GetFavoritesUseCase {
  final ServicesRepository _repository;

  GetFavoritesUseCase(this._repository);

  Future<List<int>> call() async {
    return await _repository.getFavoriteIds();
  }

  static GetFavoritesUseCase get() {
    return getIt.getOrRegister<GetFavoritesUseCase>(
      () => GetFavoritesUseCase(ServicesRepository.get()),
      RegisterAs.factory,
    );
  }
}
