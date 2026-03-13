import 'package:flutter_work_test/core/exceptions/api_exception.dart';
import 'package:flutter_work_test/core/network/network_status.dart';
import 'package:flutter_work_test/features/create_order/domain/entities/order.dart';
import 'package:flutter_work_test/features/create_order/domain/repositories/order_repository.dart';
import 'package:flutter_work_test/features/create_order/data/datasources/order_remote_datasource.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDataSource remoteDataSource;
  final NetworkStatus networkStatus;

  OrderRepositoryImpl({required this.remoteDataSource, required this.networkStatus});

  @override
  Future<Order> createOrder({required int userId, required int serviceId}) async {
    if (!await networkStatus.isConnected) {
      throw ApiException(message: 'Нет соединения с интернетом', statusCode: null);
    }

    final model = await remoteDataSource.createOrder(userId, serviceId);
    return model.toEntity();
  }
}
