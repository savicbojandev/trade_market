import "package:dio/dio.dart";
import "package:trade_market/infrastructure/common/const/infrastructure_const.dart";

class RetryInterceptor extends Interceptor {
  RetryInterceptor(this.dio);

  final Dio dio;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final requestOptions = err.requestOptions;
    final shouldRetry =
        requestOptions.extra[InfrastructureConst.retryRequestExtraKey]
            as bool? ??
        false;
    requestOptions.extra.remove(InfrastructureConst.retryRequestExtraKey);

    if (!shouldRetry) {
      return super.onError(err, handler);
    }

    try {
      final response = await dio.fetch<dynamic>(requestOptions);

      handler.resolve(response);
    } on DioException catch (e) {
      handler.reject(e);
    }
  }
}
