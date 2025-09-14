// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pricing.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PricingPackageImpl _$$PricingPackageImplFromJson(Map<String, dynamic> json) =>
    _$PricingPackageImpl(
      id: json['id'] as String,
      minutes: (json['minutes'] as num).toInt(),
      priceGhs: (json['priceGhs'] as num).toDouble(),
    );

Map<String, dynamic> _$$PricingPackageImplToJson(
        _$PricingPackageImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'minutes': instance.minutes,
      'priceGhs': instance.priceGhs,
    };

_$ReservationImpl _$$ReservationImplFromJson(Map<String, dynamic> json) =>
    _$ReservationImpl(
      reservationId: json['reservationId'] as String,
      bikeId: json['bikeId'] as String,
      stationId: json['stationId'] as String,
      expiresAt: DateTime.parse(json['expiresAt'] as String),
    );

Map<String, dynamic> _$$ReservationImplToJson(_$ReservationImpl instance) =>
    <String, dynamic>{
      'reservationId': instance.reservationId,
      'bikeId': instance.bikeId,
      'stationId': instance.stationId,
      'expiresAt': instance.expiresAt.toIso8601String(),
    };

_$RideImpl _$$RideImplFromJson(Map<String, dynamic> json) => _$RideImpl(
      rideId: json['rideId'] as String,
      bikeId: json['bikeId'] as String,
      packageId: json['packageId'] as String?,
      startedAt: DateTime.parse(json['startedAt'] as String),
      endedAt: json['endedAt'] == null
          ? null
          : DateTime.parse(json['endedAt'] as String),
      costGhs: (json['costGhs'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$RideImplToJson(_$RideImpl instance) =>
    <String, dynamic>{
      'rideId': instance.rideId,
      'bikeId': instance.bikeId,
      'packageId': instance.packageId,
      'startedAt': instance.startedAt.toIso8601String(),
      'endedAt': instance.endedAt?.toIso8601String(),
      'costGhs': instance.costGhs,
    };

_$WalletImpl _$$WalletImplFromJson(Map<String, dynamic> json) => _$WalletImpl(
      balanceGhs: (json['balanceGhs'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$WalletImplToJson(_$WalletImpl instance) =>
    <String, dynamic>{
      'balanceGhs': instance.balanceGhs,
    };

_$FeedbackEntryImpl _$$FeedbackEntryImplFromJson(Map<String, dynamic> json) =>
    _$FeedbackEntryImpl(
      id: json['id'] as String,
      rating: (json['rating'] as num).toInt(),
      category: json['category'] as String?,
      message: json['message'] as String?,
      rideId: json['rideId'] as String?,
      at: DateTime.parse(json['at'] as String),
    );

Map<String, dynamic> _$$FeedbackEntryImplToJson(_$FeedbackEntryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'rating': instance.rating,
      'category': instance.category,
      'message': instance.message,
      'rideId': instance.rideId,
      'at': instance.at.toIso8601String(),
    };
