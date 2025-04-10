// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'instrument_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InstrumentModel _$InstrumentModelFromJson(Map<String, dynamic> json) =>
    InstrumentModel(
      ticker: json['ticker'] as String,
      name: json['name'] as String,
      exchange: json['exchange'] as String,
      currency: json['currency'] as String,
      lastTradedPrice: (json['lastTradedPrice'] as num).toDouble(),
    );

Map<String, dynamic> _$InstrumentModelToJson(InstrumentModel instance) =>
    <String, dynamic>{
      'ticker': instance.ticker,
      'name': instance.name,
      'exchange': instance.exchange,
      'currency': instance.currency,
      'lastTradedPrice': instance.lastTradedPrice,
    };
