import "package:multiple_result/multiple_result.dart";
import "package:trade_market/infrastructure/models/error_type.dart";

class TMError {
  TMError({
    required this.message,
    this.type = ErrorType.unknown,
  });

  final String message;
  final ErrorType type;

  Result<dynamic, TMError> get asResult => Result.error(this);

  @override
  String toString() => message;
}
