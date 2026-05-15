// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CardViewModel _$CardViewModelFromJson(Map<String, dynamic> json) =>
    CardViewModel(
      symbol: json['symbol'] as String,
      zDeltaRotation: (json['zDeltaRotation'] as num).toDouble(),
    );

Map<String, dynamic> _$CardViewModelToJson(CardViewModel instance) =>
    <String, dynamic>{
      'symbol': instance.symbol,
      'zDeltaRotation': instance.zDeltaRotation,
    };
