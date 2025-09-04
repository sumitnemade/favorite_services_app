import 'package:get_it_lazyload/get_it_lazyload.dart';

import '../../core/di/injection_container.dart';
import '../entities/services_response_entity.dart';
import '../repositories/services_repository.dart';

class GetServicesUseCase {
  final ServicesRepository _repository;

  GetServicesUseCase(this._repository);

  Future<ServicesResponseEntity> call({int page = 1, int limit = 20}) async {
    return await _repository.getServices(page: page, limit: limit);
  }

  static GetServicesUseCase get() {
    return getIt.getOrRegister<GetServicesUseCase>(
      () => GetServicesUseCase(ServicesRepository.get()),
      RegisterAs.factory,
    );
  }
}
