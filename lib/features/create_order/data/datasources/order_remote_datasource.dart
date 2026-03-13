import 'package:flutter_work_test/core/network/api_config.dart';
import 'package:flutter_work_test/core/network/dio_client.dart';
import 'package:flutter_work_test/features/create_order/data/models/order_model.dart';

class OrderRemoteDataSource {
  final DioClient dioClient;

  OrderRemoteDataSource({required this.dioClient});

  Future<OrderModel> createOrder(int userId, int serviceId) async {
    final response = await dioClient.post(
      ApiConfig.createOrder,
      data: {'userId': userId, 'serviceId': serviceId},
    );

    return OrderModel.fromJson(response.data);
  }
}
