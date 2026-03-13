import 'package:flutter_work_test/features/create_order/domain/entities/order.dart';

abstract class OrderRepository {
  Future<Order> createOrder({required int userId, required int serviceId});
}
