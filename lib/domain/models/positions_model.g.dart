// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'positions_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PositionsModel _$PositionsModelFromJson(Map<String, dynamic> json) =>
    PositionsModel(
      positions:
          (json['positions'] as List<dynamic>)
              .map((e) => PositionModel.fromJson(e as Map<String, dynamic>))
              .toList(),
    );

Map<String, dynamic> _$PositionsModelToJson(PositionsModel instance) =>
    <String, dynamic>{'positions': instance.positions};
