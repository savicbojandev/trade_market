import "package:dio/dio.dart";
import "package:trade_market/infrastructure/api/response_status_code.dart";
import "package:trade_market/infrastructure/common/const/infrastructure_const.dart";

class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor();

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != ResponseStatusCode.unauthorized.code) {
      return super.onError(err, handler);
    }

    final options = err.response?.requestOptions;
    if (options == null) {
      return super.onError(err, handler);
    }

    final headers = options.headers;

    // If previous request had no token, don't retry.
    if (headers[InfrastructureConst.authorizationHeaderKey] == null) {
      return super.onError(err, handler);
    }

    // Remove old token and mark request to retry. Retry will be done by RetryInceptor.
    options.headers.remove(InfrastructureConst.authorizationHeaderKey);
    options.extra[InfrastructureConst.retryRequestExtraKey] = true;

    super.onError(err, handler);
  }
}
