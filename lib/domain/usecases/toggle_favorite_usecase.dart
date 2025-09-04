import 'package:get_it_lazyload/get_it_lazyload.dart';

import '../../core/di/injection_container.dart';
import '../repositories/services_repository.dart';

class ToggleFavoriteUseCase {
  final ServicesRepository _repository;

  ToggleFavoriteUseCase(this._repository);

  Future<void> call(int serviceId) async {
    final isFavorite = await _repository.isFavorite(serviceId);

    if (isFavorite) {
      await _repository.removeFromFavorites(serviceId);
    } else {
      await _repository.addToFavorites(serviceId);
    }
  }

  static ToggleFavoriteUseCase get() {
    return getIt.getOrRegister<ToggleFavoriteUseCase>(
      () => ToggleFavoriteUseCase(ServicesRepository.get()),
      RegisterAs.factory,
    );
  }
}
