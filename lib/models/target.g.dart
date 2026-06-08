// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'target.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TargetImpl _$$TargetImplFromJson(Map<String, dynamic> json) => _$TargetImpl(
      id: json['id'] as String,
      targetLat: (json['target_lat'] as num).toDouble(),
      targetLng: (json['target_lng'] as num).toDouble(),
    );

Map<String, dynamic> _$$TargetImplToJson(_$TargetImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'target_lat': instance.targetLat,
      'target_lng': instance.targetLng,
    };
