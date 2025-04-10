// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'balance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BalanceModel _$BalanceModelFromJson(Map<String, dynamic> json) => BalanceModel(
  netValue: (json['netValue'] as num).toDouble(),
  pnl: (json['pnl'] as num).toDouble(),
  pnlPercentage: (json['pnlPercentage'] as num).toDouble(),
);

Map<String, dynamic> _$BalanceModelToJson(BalanceModel instance) =>
    <String, dynamic>{
      'netValue': instance.netValue,
      'pnl': instance.pnl,
      'pnlPercentage': instance.pnlPercentage,
    };
