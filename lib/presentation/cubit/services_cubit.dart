import 'package:bloc/bloc.dart';
import 'package:get_it_lazyload/get_it_lazyload.dart';
import '../../core/di/injection_container.dart';
import '../../domain/usecases/get_services_usecase.dart';
import '../../domain/usecases/toggle_favorite_usecase.dart';
import '../../domain/usecases/get_favorites_usecase.dart';
import 'services_state.dart';

class ServicesCubit extends Cubit<ServicesState> {
  final GetServicesUseCase _getServicesUseCase;
  final ToggleFavoriteUseCase _toggleFavoriteUseCase;
  final GetFavoritesUseCase _getFavoritesUseCase;

  int _currentPage = 1;
  static const int _pageSize = 20;

  ServicesCubit(
    this._getServicesUseCase,
    this._toggleFavoriteUseCase,
    this._getFavoritesUseCase,
  ) : super(const ServicesInitial());

  Future<void> loadServices({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
    }

    try {
      if (state is ServicesInitial || refresh) {
        emit(const ServicesLoading());
      }

      final response = await _getServicesUseCase(
        page: _currentPage,
        limit: _pageSize,
      );

      final favoriteIds = await _getFavoritesUseCase();
      final favoriteServices = response.services
          .where((service) => favoriteIds.contains(service.id))
          .toList();

      emit(
        ServicesLoaded(
          services: response.services,
          favoriteServices: favoriteServices,
          currentTab: 0,
          hasMore: response.hasMore,
        ),
      );
    } catch (e) {
      emit(ServicesError('Failed to load services: $e'));
    }
  }

  Future<void> loadMoreServices() async {
    if (state is! ServicesLoaded) return;

    final currentState = state as ServicesLoaded;
    if (!currentState.hasMore || currentState.isLoadingMore) return;

    emit(currentState.copyWith(isLoadingMore: true));

    try {
      _currentPage++;
      final response = await _getServicesUseCase(
        page: _currentPage,
        limit: _pageSize,
      );

      final favoriteIds = await _getFavoritesUseCase();
      final favoriteServices = response.services
          .where((service) => favoriteIds.contains(service.id))
          .toList();

      final updatedServices = [...currentState.services, ...response.services];
      final updatedFavoriteServices = [
        ...currentState.favoriteServices,
        ...favoriteServices,
      ];

      emit(
        currentState.copyWith(
          services: updatedServices,
          favoriteServices: updatedFavoriteServices,
          hasMore: response.hasMore,
          isLoadingMore: false,
        ),
      );
    } catch (e) {
      _currentPage--; // Revert page increment on error
      emit(
        currentState.copyWith(
          isLoadingMore: false,
          error: 'Failed to load more services: $e',
        ),
      );
    }
  }

  Future<void> toggleFavorite(int serviceId) async {
    if (state is! ServicesLoaded) return;

    final currentState = state as ServicesLoaded;

    try {
      await _toggleFavoriteUseCase(serviceId);

      // Update favorite services list
      final favoriteIds = await _getFavoritesUseCase();
      final favoriteServices = currentState.services
          .where((service) => favoriteIds.contains(service.id))
          .toList();

      emit(currentState.copyWith(favoriteServices: favoriteServices));
    } catch (e) {
      emit(currentState.copyWith(error: 'Failed to update favorites: $e'));
    }
  }

  void switchTab(int tabIndex) {
    if (state is! ServicesLoaded) return;

    final currentState = state as ServicesLoaded;
    emit(currentState.copyWith(currentTab: tabIndex));
  }

  static ServicesCubit get() {
    return getIt.getOrRegister<ServicesCubit>(
      () => ServicesCubit(
        GetServicesUseCase.get(),
        ToggleFavoriteUseCase.get(),
        GetFavoritesUseCase.get(),
      ),
      RegisterAs.factory,
    );
  }
}
