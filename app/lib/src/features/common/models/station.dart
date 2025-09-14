import 'package:freezed_annotation/freezed_annotation.dart';

part 'station.freezed.dart';
part 'station.g.dart';

@freezed
class Station with _$Station {
  const factory Station({
    required String id,
    required String name,
    @Default(0) int bikes,
    @Default(0) int accessible,
  }) = _Station;

  factory Station.fromJson(Map<String, dynamic> json) =>
      _$StationFromJson(json);
}

@freezed
class Bike with _$Bike {
  const factory Bike({
    required String id,
    required String stationId,
    @Default(0) int battery,
    @Default(false) bool accessible,
  }) = _Bike;

  factory Bike.fromJson(Map<String, dynamic> json) => _$BikeFromJson(json);
}
