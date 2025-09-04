import 'package:dio/dio.dart';
import 'package:get_it_lazyload/get_it_lazyload.dart';
import '../../core/di/injection_container.dart';
import '../models/services_response_model.dart';
import '../models/service_model.dart';

class ServicesRemoteDataSource {
  final Dio _dio;

  ServicesRemoteDataSource(this._dio);

  // Get services from API and return as-is
  Future<ServicesResponseModel> getServices({
    int page = 1,
    int limit = 20,
  }) async {
    try {
      // Using JSONPlaceholder as primary since it's more reliable
      final response = await _dio.get(
        '/posts',
        queryParameters: {'_page': page, '_limit': limit},
      );

      final rawData = response.data as List<dynamic>;

      // Return API data as-is without transformation
      final services = rawData.map((json) {
        final data = json as Map<String, dynamic>;
        return ServiceModel(
          id: data['id'],
          name: data['title'] ?? 'Service ${data['id']}',
          description: data['body'] ?? 'Description for service ${data['id']}',
          category: 'General',
          // Default category
          price: 50.0,
          // Default price
          imageUrl: 'https://picsum.photos/200/200?random=${data['id']}',
          rating: 4.0,
          // Default rating
          reviewCount: 10,
          // Default review count
          isAvailable: true, // Default availability
        );
      }).toList();

      return ServicesResponseModel(
        services: services,
        total: 100,
        page: page,
        limit: limit,
        hasMore: page * limit < 100,
      );
    } catch (e) {
      return Future.value([] as ServicesResponseModel);
    }
  }

  static ServicesRemoteDataSource get() {
    return getIt.getOrRegister<ServicesRemoteDataSource>(
      () => ServicesRemoteDataSource(getIt<Dio>()),
      RegisterAs.lazySingleton,
    );
  }
}
