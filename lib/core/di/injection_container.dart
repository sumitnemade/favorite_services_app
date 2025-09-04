import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:get_it_lazyload/get_it_lazyload.dart';
import '../../data/datasources/services_local_datasource.dart';

final GetIt getIt = GetIt.instance;

Future<void> initializeDependencies() async {
  await ServicesLocalDataSource.init();

  getIt.getOrRegister<Dio>(
    () => Dio(
      BaseOptions(
        baseUrl: 'https://jsonplaceholder.typicode.com',
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    ),
    RegisterAs.singleton,
  );
}
