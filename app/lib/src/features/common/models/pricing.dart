import 'package:freezed_annotation/freezed_annotation.dart';

part 'pricing.freezed.dart';
part 'pricing.g.dart';

@freezed
class PricingPackage with _$PricingPackage {
  const factory PricingPackage({
    required String id,
    required int minutes,
    required double priceGhs,
  }) = _PricingPackage;

  factory PricingPackage.fromJson(Map<String, dynamic> json) =>
      _$PricingPackageFromJson(json);
}

@freezed
class Reservation with _$Reservation {
  const factory Reservation({
    required String reservationId,
    required String bikeId,
    required String stationId,
    required DateTime expiresAt,
  }) = _Reservation;

  factory Reservation.fromJson(Map<String, dynamic> json) =>
      _$ReservationFromJson(json);
}

@freezed
class Ride with _$Ride {
  const factory Ride({
    required String rideId,
    required String bikeId,
    String? packageId,
    required DateTime startedAt,
    DateTime? endedAt,
    @Default(0.0) double costGhs,
  }) = _Ride;

  factory Ride.fromJson(Map<String, dynamic> json) => _$RideFromJson(json);
}

@freezed
class Wallet with _$Wallet {
  const factory Wallet({
    @Default(0.0) double balanceGhs,
  }) = _Wallet;

  factory Wallet.fromJson(Map<String, dynamic> json) => _$WalletFromJson(json);
}

@freezed
class FeedbackEntry with _$FeedbackEntry {
  const factory FeedbackEntry({
    required String id,
    required int rating,
    String? category,
    String? message,
    String? rideId,
    required DateTime at,
  }) = _FeedbackEntry;

  factory FeedbackEntry.fromJson(Map<String, dynamic> json) =>
      _$FeedbackEntryFromJson(json);
}
