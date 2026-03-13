import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_work_test/core/network/dio_client.dart';
import 'package:flutter_work_test/core/network/mock_dio_client.dart';
import 'package:flutter_work_test/core/network/network_status.dart';
import 'package:flutter_work_test/features/create_order/data/datasources/order_remote_datasource.dart';
import 'package:flutter_work_test/features/create_order/data/repositories/order_repository_impl.dart';
import 'package:flutter_work_test/features/create_order/domain/repositories/order_repository.dart';
import 'package:flutter_work_test/features/create_order/domain/usecases/create_order_usecase.dart';
import 'package:flutter_work_test/features/create_order/presentation/bloc/order_cubit.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> init({bool useMock = false}) async {
  // Network Status
  sl.registerLazySingleton<NetworkStatus>(() => NetworkStatusImpl(connectivity: Connectivity()));

  // Dio Client - реализация в зависимости от флага, мок или реальный сервер.
  if (useMock) {
    sl.registerLazySingleton<DioClient>(() => MockDioClient());
  } else {
    sl.registerLazySingleton<DioClient>(() => DioClient());
  }

  // Data Sources
  sl.registerLazySingleton<OrderRemoteDataSource>(() => OrderRemoteDataSource(dioClient: sl()));

  // Repositories
  sl.registerLazySingleton<OrderRepository>(
    () => OrderRepositoryImpl(remoteDataSource: sl(), networkStatus: sl()),
  );

  // Use Cases
  sl.registerLazySingleton<CreateOrderUseCase>(() => CreateOrderUseCase(repository: sl()));

  // BLoC / Cubit
  sl.registerFactory<OrderCubit>(() => OrderCubit(createOrderUseCase: sl()));
}
