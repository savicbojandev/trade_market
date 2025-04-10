import "dart:developer";

import "package:trade_market/infrastructure/api/api_client.dart";

class DataRepository {
  DataRepository() : _apiClient = DioService.ppPublicApi();

  final DioService _apiClient;

  Future<void> getData() async {
    final response = await _apiClient.get("c/60b7-70a6-4ee3-bae8");

    response.when(
      success: (responseModel) {
        log("responseModel: $responseModel");
      },
      message: (message) {
        print("message: $message");
      },
      error: (error) {
        print("error: ${error.message}");
      },
    );
  }
}
