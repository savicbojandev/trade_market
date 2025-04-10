import "package:freezed_annotation/freezed_annotation.dart";
import "package:trade_market/domain/models/portfolio_model.dart";

part "portfolio_response_model.g.dart";

@JsonSerializable()
class PortfolioResponseModel {
  PortfolioResponseModel({required this.portfolio});

  factory PortfolioResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PortfolioResponseModelFromJson(json);

  final PortfolioModel portfolio;

  Map<String, dynamic> toJson() => _$PortfolioResponseModelToJson(this);

  PortfolioResponseModel copyWith({PortfolioModel? portfolio}) =>
      PortfolioResponseModel(portfolio: portfolio ?? this.portfolio);
}
