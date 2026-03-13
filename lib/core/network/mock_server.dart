class MockServer {
  static Future<Map<String, dynamic>> createOrder(int userId, int serviceId) async {
    await Future.delayed(const Duration(seconds: 2));

    return {'order_id': 1, 'status': 'created', 'payment_url': 'YouNeedThisDeveloper.com'};
  }
}
