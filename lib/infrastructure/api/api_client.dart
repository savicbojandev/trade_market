import "package:dio/dio.dart";
import "package:flutter/foundation.dart";
import "package:trade_market/infrastructure/api/auth_interceptor.dart";
import "package:trade_market/infrastructure/api/logging_interceptor.dart";
import "package:trade_market/infrastructure/api/network_response.dart";
import "package:trade_market/infrastructure/api/retry_interceptor.dart";
import "package:trade_market/infrastructure/common/const/infrastructure_const.dart";
import "package:trade_market/infrastructure/models/error_model.dart";
import "package:trade_market/infrastructure/models/error_type.dart";
import "package:trade_market/infrastructure/models/td_error.dart";

class DioService {
  factory DioService.ppAuthApi() {
    final dio = Dio(BaseOptions(baseUrl: InfrastructureConst.baseUrl));
    final authInterceptor = AuthInterceptor();
    final retryInterceptor = RetryInterceptor(dio);
    dio.interceptors.addAll([
      authInterceptor,
      retryInterceptor,
    ]);

    if (kDebugMode) {
      dio.interceptors.insert(0, LoggingInterceptor());
    }

    return DioService._(dio);
  }

  factory DioService.ppPublicApi() {
    final dio = Dio(BaseOptions(baseUrl: InfrastructureConst.baseUrl));

    if (kDebugMode) {
      dio.interceptors.add(LoggingInterceptor());
    }

    return DioService._(dio);
  }

  DioService._(this._dio);

  final Dio _dio;

  Future<NetworkResponse> get(
    String url, {
    Object? body,
    Map<String, dynamic>? queryParameters = const {},
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) async {
    final options = _createOptions(headers);

    final request = _dio.get<dynamic>(
      url,
      data: body,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );

    return _executeRequest(request);
  }

  Future<NetworkResponse> post(
    String url,
    Object? body, {
    Map<String, dynamic>? queryParameters = const {},
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) async {
    final options = _createOptions(headers);

    final request = _dio.post<dynamic>(
      url,
      queryParameters: queryParameters,
      data: body,
      options: options,
      cancelToken: cancelToken,
    );

    return _executeRequest(request);
  }

  Options _createOptions(Map<String, String>? customHeaders) {
    final headers = {...InfrastructureConst.headers, ...?customHeaders};

    return Options(
      headers: headers,
    );
  }

  Future<NetworkResponse> _processResponse(Response response) async {
    final resultData = response.data;

    if (resultData != null) return NetworkResponse.success(resultData);

    final resultString =
        response.data is String ? response.data as String : null;

    if (resultString != null) {
      return NetworkResponse.message(resultString);
    }

    return NetworkResponse.error(
      TMError(
        message: "Error while parsing response",
        type: ErrorType.failedParsing,
      ),
    );
  }

  Future<NetworkResponse> _executeRequest(Future<Response> request) async {
    try {
      final response = await request;

      return _processResponse(response);
    } on DioException catch (dioError) {
      return NetworkResponse.error(_handleDioError(dioError));
    } on Exception catch (exception) {
      return NetworkResponse.error(
        TMError(message: exception.toString()),
      );
    }
  }

  TMError _handleDioError(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.cancel:
        return TMError(
          message: "Request cancelled",
          type: ErrorType.dioCancel,
        );
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.connectionError:
        return TMError(
          message: "Connection timeout",
          type: ErrorType.connectionError,
        );
      case DioExceptionType.receiveTimeout:
        return TMError(
          message: "Receive timeout",
          type: ErrorType.receiveTimeout,
        );
      case DioExceptionType.badResponse:
        return _handleResponseError(dioError);
      case DioExceptionType.sendTimeout:
        return TMError(
          message: "Send timeout",
          type: ErrorType.sendTimeout,
        );
      case DioExceptionType.badCertificate:
        return TMError(
          message: "Bad certificate",
        );
      case DioExceptionType.unknown:
        return TMError(
          message: "Unknown error",
        );
    }
  }

  TMError _handleResponseError(DioException error) {
    final response = error.response;
    if (response == null) return TMError(message: "Response is null");

    final errorModel = ErrorModel(errorMessage: response.data);
    return TMError(message: errorModel.errorMessage ?? "");
  }
}
