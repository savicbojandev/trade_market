import "package:freezed_annotation/freezed_annotation.dart";
import "package:trade_market/infrastructure/models/td_error.dart";

part "network_response.freezed.dart";

@freezed
class NetworkResponse with _$NetworkResponse {
  const factory NetworkResponse.success(dynamic data) = Ok;

  const factory NetworkResponse.message(String message) = OkWithMessage;

  const factory NetworkResponse.error(TMError e) = ERROR;
}
