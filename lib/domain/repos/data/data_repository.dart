import "package:trade_market/infrastructure/api/api_client.dart";

class DataRepository {
  DataRepository() : _apiClient = DioService.ppPublicApi();

  final DioService _apiClient;

  Future<void> getData() async {
    await _apiClient.get("URL DO APIJA");
  }
}
