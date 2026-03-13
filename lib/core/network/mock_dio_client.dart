import 'package:dio/dio.dart';
import 'package:flutter_work_test/core/network/dio_client.dart';

class MockDioClient extends DioClient {
  @override
  Future<Response> post(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    await Future.delayed(const Duration(seconds: 2));

    if (path == '/api/orders') {
      try {
        final body = data as Map<String, dynamic>;
        final userId = body['userId'] as int;

        if (userId <= 0) {
          throw DioException(
            requestOptions: RequestOptions(path: path),
            response: Response(
              requestOptions: RequestOptions(path: path),
              data: {'error': 'Invalid user ID'},
              statusCode: 400,
            ),
          );
        }

        return Response(
          requestOptions: RequestOptions(path: path),
          data: {'order_id': 1, 'status': 'created', 'payment_url': 'YouNeedThisDeveloper.com'},
          statusCode: 200,
        );
      } catch (e) {
        throw DioException(
          requestOptions: RequestOptions(path: path),
          error: e.toString(),
          response: Response(
            requestOptions: RequestOptions(path: path),
            data: {'error': e.toString()},
            statusCode: 400,
          ),
        );
      }
    }

    throw DioException(
      requestOptions: RequestOptions(path: path),
      error: 'Unknown endpoint: $path',
      response: Response(
        requestOptions: RequestOptions(path: path),
        data: {'error': 'Endpoint not found'},
        statusCode: 404,
      ),
    );
  }
}
