import 'package:flutter_work_test/features/create_order/domain/entities/order.dart';
import 'package:flutter_work_test/features/create_order/domain/repositories/order_repository.dart';

class CreateOrderUseCase {
  final OrderRepository repository;

  CreateOrderUseCase({required this.repository});

  Future<Order> call({required int userId, required int serviceId}) async {
    return await repository.createOrder(userId: userId, serviceId: serviceId);
  }
}
