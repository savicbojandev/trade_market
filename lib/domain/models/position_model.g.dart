// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'position_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PositionModel _$PositionModelFromJson(Map<String, dynamic> json) =>
    PositionModel(
      quantity: (json['quantity'] as num).toDouble(),
      averagePrice: (json['averagePrice'] as num).toDouble(),
      cost: (json['cost'] as num).toDouble(),
      marketValue: (json['marketValue'] as num).toDouble(),
      instrument: InstrumentModel.fromJson(
        json['instrument'] as Map<String, dynamic>,
      ),
      pnl: (json['pnl'] as num).toDouble(),
      pnlPercentage: (json['pnlPercentage'] as num).toDouble(),
    );

Map<String, dynamic> _$PositionModelToJson(PositionModel instance) =>
    <String, dynamic>{
      'quantity': instance.quantity,
      'averagePrice': instance.averagePrice,
      'cost': instance.cost,
      'instrument': instance.instrument,
      'marketValue': instance.marketValue,
      'pnl': instance.pnl,
      'pnlPercentage': instance.pnlPercentage,
    };
