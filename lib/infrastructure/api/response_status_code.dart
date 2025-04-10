import "package:collection/collection.dart";
import "package:trade_market/infrastructure/models/error_type.dart";
import "package:trade_market/infrastructure/models/td_error.dart";

enum ResponseStatusCode {
  ok(200),
  created(201),
  accepted(202),
  noContent(204),
  badRequest(400),
  unauthorized(401),
  forbidden(403),
  notFound(404),
  methodNotAllowed(405),
  notAcceptable(406),
  conflict(409),
  preconditionFailed(412),
  tooManyRequests(429),
  internalServerError(500),
  serviceUnavailable(503),
  gatewayTimeout(504);

  const ResponseStatusCode(this.code);

  final int code;

  static ResponseStatusCode? fromCode(int code) =>
      ResponseStatusCode.values.firstWhereOrNull(
        (element) => element.code == code,
      );
}

extension ResponseCodeTDErrorExtension on ResponseStatusCode? {
  TMError get asTDError {
    switch (this) {
      case ResponseStatusCode.badRequest:
        return TMError(message: "Bad request", type: ErrorType.badRequest);
      case ResponseStatusCode.unauthorized:
        return TMError(message: "Unauthorized", type: ErrorType.unauthorized);

      case ResponseStatusCode.forbidden:
        return TMError(message: "Forbidden", type: ErrorType.forbidden);

      case ResponseStatusCode.notFound:
        return TMError(message: "Not found", type: ErrorType.notFound);

      case ResponseStatusCode.internalServerError:
        return TMError(
          message: "Internal server error",
          type: ErrorType.internalServerError,
        );
      case ResponseStatusCode.ok:
      case ResponseStatusCode.created:
      case ResponseStatusCode.accepted:
      case ResponseStatusCode.noContent:
      case ResponseStatusCode.methodNotAllowed:
      case ResponseStatusCode.notAcceptable:
      case ResponseStatusCode.conflict:
      case ResponseStatusCode.preconditionFailed:
      case ResponseStatusCode.tooManyRequests:
      case ResponseStatusCode.serviceUnavailable:
      case ResponseStatusCode.gatewayTimeout:
      case null:
        return TMError(message: "Unknown error");
    }
  }
}
