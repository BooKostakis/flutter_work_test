import 'package:dio/dio.dart';
import 'package:flutter_work_test/core/exceptions/api_exception.dart';
import 'package:flutter_work_test/core/network/api_config.dart';

class DioClient {
  late final Dio dio;

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConfig.baseUrl,
        connectTimeout: Duration(seconds: ApiConfig.timeoutSeconds),
        receiveTimeout: Duration(seconds: ApiConfig.timeoutSeconds),
        sendTimeout: Duration(seconds: ApiConfig.timeoutSeconds),
        headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
      ),
    );

    _addInterceptors();
  }

  void _addInterceptors() {
    dio.interceptors.add(
      InterceptorsWrapper(
        onError: (DioException error, ErrorInterceptorHandler handler) {
          final apiException = _handleDioError(error);
          handler.reject(error.copyWith(error: apiException, message: apiException.message));
        },
        onResponse: (Response response, ResponseInterceptorHandler handler) {
          if (response.data is Map && response.data['error'] != null) {
            handler.reject(
              DioException(
                requestOptions: response.requestOptions,
                response: response,
                error: ApiException(
                  message: response.data['message'] ?? 'Unknown error',
                  statusCode: 400,
                ),
              ),
            );
          } else {
            handler.next(response);
          }
        },
      ),
    );
  }

  Future<Response> post(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } on DioException catch (e) {
      if (e.error is ApiException) {
        throw e.error as ApiException;
      }
      throw _handleDioError(e);
    } catch (e) {
      throw ApiException(message: 'Network error: ${e.toString()}', originalError: e);
    }
  }

  ApiException _handleDioError(DioException error) {
    String message;
    int? statusCode = error.response?.statusCode;

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        message = 'Превышено время ожидания, попробуйте еще раз';
        break;

      case DioExceptionType.cancel:
        message = 'Запрос был отменен';
        break;

      case DioExceptionType.badResponse:
        message = _parseErrorResponse(error);
        break;

      case DioExceptionType.connectionError:
        message = 'Ошибка подключения к интернету';
        break;

      default:
        message = error.message ?? 'Неизвестная ошибка';
    }

    return ApiException(message: message, statusCode: statusCode, originalError: error);
  }

  String _parseErrorResponse(DioException error) {
    final statusCode = error.response?.statusCode;

    if (statusCode == 400) {
      return 'Неверные данные запроса';
    } else if (statusCode == 401) {
      return 'Требуется авторизация';
    } else if (statusCode == 403) {
      return 'Доступ запрещен';
    } else if (statusCode == 404) {
      return 'Ресурс не найден';
    } else if (statusCode == 500) {
      return 'Внутренняя ошибка сервера';
    }

    try {
      final data = error.response?.data;
      if (data is Map<String, dynamic>) {
        return data['message'] ??
            data['error'] ??
            data['error_description'] ??
            'Ошибка сервера ($statusCode)';
      } else if (data is String) {
        return data;
      }
    } catch (e) {
      // Ignore parsing errors
    }

    return 'Ошибка сервера (${error.response?.statusCode})';
  }
}
