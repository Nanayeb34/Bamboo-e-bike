// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'station.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StationImpl _$$StationImplFromJson(Map<String, dynamic> json) =>
    _$StationImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      bikes: (json['bikes'] as num?)?.toInt() ?? 0,
      accessible: (json['accessible'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$StationImplToJson(_$StationImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'bikes': instance.bikes,
      'accessible': instance.accessible,
    };

_$BikeImpl _$$BikeImplFromJson(Map<String, dynamic> json) => _$BikeImpl(
      id: json['id'] as String,
      stationId: json['stationId'] as String,
      battery: (json['battery'] as num?)?.toInt() ?? 0,
      accessible: json['accessible'] as bool? ?? false,
    );

Map<String, dynamic> _$$BikeImplToJson(_$BikeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'stationId': instance.stationId,
      'battery': instance.battery,
      'accessible': instance.accessible,
    };
