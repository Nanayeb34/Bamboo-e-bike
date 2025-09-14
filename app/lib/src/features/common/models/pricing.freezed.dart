// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pricing.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PricingPackage _$PricingPackageFromJson(Map<String, dynamic> json) {
  return _PricingPackage.fromJson(json);
}

/// @nodoc
mixin _$PricingPackage {
  String get id => throw _privateConstructorUsedError;
  int get minutes => throw _privateConstructorUsedError;
  double get priceGhs => throw _privateConstructorUsedError;

  /// Serializes this PricingPackage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PricingPackage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PricingPackageCopyWith<PricingPackage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PricingPackageCopyWith<$Res> {
  factory $PricingPackageCopyWith(
          PricingPackage value, $Res Function(PricingPackage) then) =
      _$PricingPackageCopyWithImpl<$Res, PricingPackage>;
  @useResult
  $Res call({String id, int minutes, double priceGhs});
}

/// @nodoc
class _$PricingPackageCopyWithImpl<$Res, $Val extends PricingPackage>
    implements $PricingPackageCopyWith<$Res> {
  _$PricingPackageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PricingPackage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? minutes = null,
    Object? priceGhs = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      minutes: null == minutes
          ? _value.minutes
          : minutes // ignore: cast_nullable_to_non_nullable
              as int,
      priceGhs: null == priceGhs
          ? _value.priceGhs
          : priceGhs // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PricingPackageImplCopyWith<$Res>
    implements $PricingPackageCopyWith<$Res> {
  factory _$$PricingPackageImplCopyWith(_$PricingPackageImpl value,
          $Res Function(_$PricingPackageImpl) then) =
      __$$PricingPackageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, int minutes, double priceGhs});
}

/// @nodoc
class __$$PricingPackageImplCopyWithImpl<$Res>
    extends _$PricingPackageCopyWithImpl<$Res, _$PricingPackageImpl>
    implements _$$PricingPackageImplCopyWith<$Res> {
  __$$PricingPackageImplCopyWithImpl(
      _$PricingPackageImpl _value, $Res Function(_$PricingPackageImpl) _then)
      : super(_value, _then);

  /// Create a copy of PricingPackage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? minutes = null,
    Object? priceGhs = null,
  }) {
    return _then(_$PricingPackageImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      minutes: null == minutes
          ? _value.minutes
          : minutes // ignore: cast_nullable_to_non_nullable
              as int,
      priceGhs: null == priceGhs
          ? _value.priceGhs
          : priceGhs // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PricingPackageImpl implements _PricingPackage {
  const _$PricingPackageImpl(
      {required this.id, required this.minutes, required this.priceGhs});

  factory _$PricingPackageImpl.fromJson(Map<String, dynamic> json) =>
      _$$PricingPackageImplFromJson(json);

  @override
  final String id;
  @override
  final int minutes;
  @override
  final double priceGhs;

  @override
  String toString() {
    return 'PricingPackage(id: $id, minutes: $minutes, priceGhs: $priceGhs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PricingPackageImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.minutes, minutes) || other.minutes == minutes) &&
            (identical(other.priceGhs, priceGhs) ||
                other.priceGhs == priceGhs));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, minutes, priceGhs);

  /// Create a copy of PricingPackage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PricingPackageImplCopyWith<_$PricingPackageImpl> get copyWith =>
      __$$PricingPackageImplCopyWithImpl<_$PricingPackageImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PricingPackageImplToJson(
      this,
    );
  }
}

abstract class _PricingPackage implements PricingPackage {
  const factory _PricingPackage(
      {required final String id,
      required final int minutes,
      required final double priceGhs}) = _$PricingPackageImpl;

  factory _PricingPackage.fromJson(Map<String, dynamic> json) =
      _$PricingPackageImpl.fromJson;

  @override
  String get id;
  @override
  int get minutes;
  @override
  double get priceGhs;

  /// Create a copy of PricingPackage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PricingPackageImplCopyWith<_$PricingPackageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Reservation _$ReservationFromJson(Map<String, dynamic> json) {
  return _Reservation.fromJson(json);
}

/// @nodoc
mixin _$Reservation {
  String get reservationId => throw _privateConstructorUsedError;
  String get bikeId => throw _privateConstructorUsedError;
  String get stationId => throw _privateConstructorUsedError;
  DateTime get expiresAt => throw _privateConstructorUsedError;

  /// Serializes this Reservation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Reservation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReservationCopyWith<Reservation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReservationCopyWith<$Res> {
  factory $ReservationCopyWith(
          Reservation value, $Res Function(Reservation) then) =
      _$ReservationCopyWithImpl<$Res, Reservation>;
  @useResult
  $Res call(
      {String reservationId,
      String bikeId,
      String stationId,
      DateTime expiresAt});
}

/// @nodoc
class _$ReservationCopyWithImpl<$Res, $Val extends Reservation>
    implements $ReservationCopyWith<$Res> {
  _$ReservationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Reservation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reservationId = null,
    Object? bikeId = null,
    Object? stationId = null,
    Object? expiresAt = null,
  }) {
    return _then(_value.copyWith(
      reservationId: null == reservationId
          ? _value.reservationId
          : reservationId // ignore: cast_nullable_to_non_nullable
              as String,
      bikeId: null == bikeId
          ? _value.bikeId
          : bikeId // ignore: cast_nullable_to_non_nullable
              as String,
      stationId: null == stationId
          ? _value.stationId
          : stationId // ignore: cast_nullable_to_non_nullable
              as String,
      expiresAt: null == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReservationImplCopyWith<$Res>
    implements $ReservationCopyWith<$Res> {
  factory _$$ReservationImplCopyWith(
          _$ReservationImpl value, $Res Function(_$ReservationImpl) then) =
      __$$ReservationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String reservationId,
      String bikeId,
      String stationId,
      DateTime expiresAt});
}

/// @nodoc
class __$$ReservationImplCopyWithImpl<$Res>
    extends _$ReservationCopyWithImpl<$Res, _$ReservationImpl>
    implements _$$ReservationImplCopyWith<$Res> {
  __$$ReservationImplCopyWithImpl(
      _$ReservationImpl _value, $Res Function(_$ReservationImpl) _then)
      : super(_value, _then);

  /// Create a copy of Reservation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reservationId = null,
    Object? bikeId = null,
    Object? stationId = null,
    Object? expiresAt = null,
  }) {
    return _then(_$ReservationImpl(
      reservationId: null == reservationId
          ? _value.reservationId
          : reservationId // ignore: cast_nullable_to_non_nullable
              as String,
      bikeId: null == bikeId
          ? _value.bikeId
          : bikeId // ignore: cast_nullable_to_non_nullable
              as String,
      stationId: null == stationId
          ? _value.stationId
          : stationId // ignore: cast_nullable_to_non_nullable
              as String,
      expiresAt: null == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReservationImpl implements _Reservation {
  const _$ReservationImpl(
      {required this.reservationId,
      required this.bikeId,
      required this.stationId,
      required this.expiresAt});

  factory _$ReservationImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReservationImplFromJson(json);

  @override
  final String reservationId;
  @override
  final String bikeId;
  @override
  final String stationId;
  @override
  final DateTime expiresAt;

  @override
  String toString() {
    return 'Reservation(reservationId: $reservationId, bikeId: $bikeId, stationId: $stationId, expiresAt: $expiresAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReservationImpl &&
            (identical(other.reservationId, reservationId) ||
                other.reservationId == reservationId) &&
            (identical(other.bikeId, bikeId) || other.bikeId == bikeId) &&
            (identical(other.stationId, stationId) ||
                other.stationId == stationId) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, reservationId, bikeId, stationId, expiresAt);

  /// Create a copy of Reservation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReservationImplCopyWith<_$ReservationImpl> get copyWith =>
      __$$ReservationImplCopyWithImpl<_$ReservationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReservationImplToJson(
      this,
    );
  }
}

abstract class _Reservation implements Reservation {
  const factory _Reservation(
      {required final String reservationId,
      required final String bikeId,
      required final String stationId,
      required final DateTime expiresAt}) = _$ReservationImpl;

  factory _Reservation.fromJson(Map<String, dynamic> json) =
      _$ReservationImpl.fromJson;

  @override
  String get reservationId;
  @override
  String get bikeId;
  @override
  String get stationId;
  @override
  DateTime get expiresAt;

  /// Create a copy of Reservation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReservationImplCopyWith<_$ReservationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Ride _$RideFromJson(Map<String, dynamic> json) {
  return _Ride.fromJson(json);
}

/// @nodoc
mixin _$Ride {
  String get rideId => throw _privateConstructorUsedError;
  String get bikeId => throw _privateConstructorUsedError;
  String? get packageId => throw _privateConstructorUsedError;
  DateTime get startedAt => throw _privateConstructorUsedError;
  DateTime? get endedAt => throw _privateConstructorUsedError;
  double get costGhs => throw _privateConstructorUsedError;

  /// Serializes this Ride to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Ride
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RideCopyWith<Ride> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RideCopyWith<$Res> {
  factory $RideCopyWith(Ride value, $Res Function(Ride) then) =
      _$RideCopyWithImpl<$Res, Ride>;
  @useResult
  $Res call(
      {String rideId,
      String bikeId,
      String? packageId,
      DateTime startedAt,
      DateTime? endedAt,
      double costGhs});
}

/// @nodoc
class _$RideCopyWithImpl<$Res, $Val extends Ride>
    implements $RideCopyWith<$Res> {
  _$RideCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Ride
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rideId = null,
    Object? bikeId = null,
    Object? packageId = freezed,
    Object? startedAt = null,
    Object? endedAt = freezed,
    Object? costGhs = null,
  }) {
    return _then(_value.copyWith(
      rideId: null == rideId
          ? _value.rideId
          : rideId // ignore: cast_nullable_to_non_nullable
              as String,
      bikeId: null == bikeId
          ? _value.bikeId
          : bikeId // ignore: cast_nullable_to_non_nullable
              as String,
      packageId: freezed == packageId
          ? _value.packageId
          : packageId // ignore: cast_nullable_to_non_nullable
              as String?,
      startedAt: null == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endedAt: freezed == endedAt
          ? _value.endedAt
          : endedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      costGhs: null == costGhs
          ? _value.costGhs
          : costGhs // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RideImplCopyWith<$Res> implements $RideCopyWith<$Res> {
  factory _$$RideImplCopyWith(
          _$RideImpl value, $Res Function(_$RideImpl) then) =
      __$$RideImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String rideId,
      String bikeId,
      String? packageId,
      DateTime startedAt,
      DateTime? endedAt,
      double costGhs});
}

/// @nodoc
class __$$RideImplCopyWithImpl<$Res>
    extends _$RideCopyWithImpl<$Res, _$RideImpl>
    implements _$$RideImplCopyWith<$Res> {
  __$$RideImplCopyWithImpl(_$RideImpl _value, $Res Function(_$RideImpl) _then)
      : super(_value, _then);

  /// Create a copy of Ride
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rideId = null,
    Object? bikeId = null,
    Object? packageId = freezed,
    Object? startedAt = null,
    Object? endedAt = freezed,
    Object? costGhs = null,
  }) {
    return _then(_$RideImpl(
      rideId: null == rideId
          ? _value.rideId
          : rideId // ignore: cast_nullable_to_non_nullable
              as String,
      bikeId: null == bikeId
          ? _value.bikeId
          : bikeId // ignore: cast_nullable_to_non_nullable
              as String,
      packageId: freezed == packageId
          ? _value.packageId
          : packageId // ignore: cast_nullable_to_non_nullable
              as String?,
      startedAt: null == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endedAt: freezed == endedAt
          ? _value.endedAt
          : endedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      costGhs: null == costGhs
          ? _value.costGhs
          : costGhs // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RideImpl implements _Ride {
  const _$RideImpl(
      {required this.rideId,
      required this.bikeId,
      this.packageId,
      required this.startedAt,
      this.endedAt,
      this.costGhs = 0.0});

  factory _$RideImpl.fromJson(Map<String, dynamic> json) =>
      _$$RideImplFromJson(json);

  @override
  final String rideId;
  @override
  final String bikeId;
  @override
  final String? packageId;
  @override
  final DateTime startedAt;
  @override
  final DateTime? endedAt;
  @override
  @JsonKey()
  final double costGhs;

  @override
  String toString() {
    return 'Ride(rideId: $rideId, bikeId: $bikeId, packageId: $packageId, startedAt: $startedAt, endedAt: $endedAt, costGhs: $costGhs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RideImpl &&
            (identical(other.rideId, rideId) || other.rideId == rideId) &&
            (identical(other.bikeId, bikeId) || other.bikeId == bikeId) &&
            (identical(other.packageId, packageId) ||
                other.packageId == packageId) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.endedAt, endedAt) || other.endedAt == endedAt) &&
            (identical(other.costGhs, costGhs) || other.costGhs == costGhs));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, rideId, bikeId, packageId, startedAt, endedAt, costGhs);

  /// Create a copy of Ride
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RideImplCopyWith<_$RideImpl> get copyWith =>
      __$$RideImplCopyWithImpl<_$RideImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RideImplToJson(
      this,
    );
  }
}

abstract class _Ride implements Ride {
  const factory _Ride(
      {required final String rideId,
      required final String bikeId,
      final String? packageId,
      required final DateTime startedAt,
      final DateTime? endedAt,
      final double costGhs}) = _$RideImpl;

  factory _Ride.fromJson(Map<String, dynamic> json) = _$RideImpl.fromJson;

  @override
  String get rideId;
  @override
  String get bikeId;
  @override
  String? get packageId;
  @override
  DateTime get startedAt;
  @override
  DateTime? get endedAt;
  @override
  double get costGhs;

  /// Create a copy of Ride
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RideImplCopyWith<_$RideImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Wallet _$WalletFromJson(Map<String, dynamic> json) {
  return _Wallet.fromJson(json);
}

/// @nodoc
mixin _$Wallet {
  double get balanceGhs => throw _privateConstructorUsedError;

  /// Serializes this Wallet to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Wallet
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WalletCopyWith<Wallet> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WalletCopyWith<$Res> {
  factory $WalletCopyWith(Wallet value, $Res Function(Wallet) then) =
      _$WalletCopyWithImpl<$Res, Wallet>;
  @useResult
  $Res call({double balanceGhs});
}

/// @nodoc
class _$WalletCopyWithImpl<$Res, $Val extends Wallet>
    implements $WalletCopyWith<$Res> {
  _$WalletCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Wallet
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? balanceGhs = null,
  }) {
    return _then(_value.copyWith(
      balanceGhs: null == balanceGhs
          ? _value.balanceGhs
          : balanceGhs // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WalletImplCopyWith<$Res> implements $WalletCopyWith<$Res> {
  factory _$$WalletImplCopyWith(
          _$WalletImpl value, $Res Function(_$WalletImpl) then) =
      __$$WalletImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double balanceGhs});
}

/// @nodoc
class __$$WalletImplCopyWithImpl<$Res>
    extends _$WalletCopyWithImpl<$Res, _$WalletImpl>
    implements _$$WalletImplCopyWith<$Res> {
  __$$WalletImplCopyWithImpl(
      _$WalletImpl _value, $Res Function(_$WalletImpl) _then)
      : super(_value, _then);

  /// Create a copy of Wallet
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? balanceGhs = null,
  }) {
    return _then(_$WalletImpl(
      balanceGhs: null == balanceGhs
          ? _value.balanceGhs
          : balanceGhs // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WalletImpl implements _Wallet {
  const _$WalletImpl({this.balanceGhs = 0.0});

  factory _$WalletImpl.fromJson(Map<String, dynamic> json) =>
      _$$WalletImplFromJson(json);

  @override
  @JsonKey()
  final double balanceGhs;

  @override
  String toString() {
    return 'Wallet(balanceGhs: $balanceGhs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WalletImpl &&
            (identical(other.balanceGhs, balanceGhs) ||
                other.balanceGhs == balanceGhs));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, balanceGhs);

  /// Create a copy of Wallet
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WalletImplCopyWith<_$WalletImpl> get copyWith =>
      __$$WalletImplCopyWithImpl<_$WalletImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WalletImplToJson(
      this,
    );
  }
}

abstract class _Wallet implements Wallet {
  const factory _Wallet({final double balanceGhs}) = _$WalletImpl;

  factory _Wallet.fromJson(Map<String, dynamic> json) = _$WalletImpl.fromJson;

  @override
  double get balanceGhs;

  /// Create a copy of Wallet
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WalletImplCopyWith<_$WalletImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FeedbackEntry _$FeedbackEntryFromJson(Map<String, dynamic> json) {
  return _FeedbackEntry.fromJson(json);
}

/// @nodoc
mixin _$FeedbackEntry {
  String get id => throw _privateConstructorUsedError;
  int get rating => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  String? get rideId => throw _privateConstructorUsedError;
  DateTime get at => throw _privateConstructorUsedError;

  /// Serializes this FeedbackEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FeedbackEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FeedbackEntryCopyWith<FeedbackEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FeedbackEntryCopyWith<$Res> {
  factory $FeedbackEntryCopyWith(
          FeedbackEntry value, $Res Function(FeedbackEntry) then) =
      _$FeedbackEntryCopyWithImpl<$Res, FeedbackEntry>;
  @useResult
  $Res call(
      {String id,
      int rating,
      String? category,
      String? message,
      String? rideId,
      DateTime at});
}

/// @nodoc
class _$FeedbackEntryCopyWithImpl<$Res, $Val extends FeedbackEntry>
    implements $FeedbackEntryCopyWith<$Res> {
  _$FeedbackEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FeedbackEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? rating = null,
    Object? category = freezed,
    Object? message = freezed,
    Object? rideId = freezed,
    Object? at = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      rating: null == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as int,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      rideId: freezed == rideId
          ? _value.rideId
          : rideId // ignore: cast_nullable_to_non_nullable
              as String?,
      at: null == at
          ? _value.at
          : at // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FeedbackEntryImplCopyWith<$Res>
    implements $FeedbackEntryCopyWith<$Res> {
  factory _$$FeedbackEntryImplCopyWith(
          _$FeedbackEntryImpl value, $Res Function(_$FeedbackEntryImpl) then) =
      __$$FeedbackEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      int rating,
      String? category,
      String? message,
      String? rideId,
      DateTime at});
}

/// @nodoc
class __$$FeedbackEntryImplCopyWithImpl<$Res>
    extends _$FeedbackEntryCopyWithImpl<$Res, _$FeedbackEntryImpl>
    implements _$$FeedbackEntryImplCopyWith<$Res> {
  __$$FeedbackEntryImplCopyWithImpl(
      _$FeedbackEntryImpl _value, $Res Function(_$FeedbackEntryImpl) _then)
      : super(_value, _then);

  /// Create a copy of FeedbackEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? rating = null,
    Object? category = freezed,
    Object? message = freezed,
    Object? rideId = freezed,
    Object? at = null,
  }) {
    return _then(_$FeedbackEntryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      rating: null == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as int,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      rideId: freezed == rideId
          ? _value.rideId
          : rideId // ignore: cast_nullable_to_non_nullable
              as String?,
      at: null == at
          ? _value.at
          : at // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FeedbackEntryImpl implements _FeedbackEntry {
  const _$FeedbackEntryImpl(
      {required this.id,
      required this.rating,
      this.category,
      this.message,
      this.rideId,
      required this.at});

  factory _$FeedbackEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$FeedbackEntryImplFromJson(json);

  @override
  final String id;
  @override
  final int rating;
  @override
  final String? category;
  @override
  final String? message;
  @override
  final String? rideId;
  @override
  final DateTime at;

  @override
  String toString() {
    return 'FeedbackEntry(id: $id, rating: $rating, category: $category, message: $message, rideId: $rideId, at: $at)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FeedbackEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.rideId, rideId) || other.rideId == rideId) &&
            (identical(other.at, at) || other.at == at));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, rating, category, message, rideId, at);

  /// Create a copy of FeedbackEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FeedbackEntryImplCopyWith<_$FeedbackEntryImpl> get copyWith =>
      __$$FeedbackEntryImplCopyWithImpl<_$FeedbackEntryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FeedbackEntryImplToJson(
      this,
    );
  }
}

abstract class _FeedbackEntry implements FeedbackEntry {
  const factory _FeedbackEntry(
      {required final String id,
      required final int rating,
      final String? category,
      final String? message,
      final String? rideId,
      required final DateTime at}) = _$FeedbackEntryImpl;

  factory _FeedbackEntry.fromJson(Map<String, dynamic> json) =
      _$FeedbackEntryImpl.fromJson;

  @override
  String get id;
  @override
  int get rating;
  @override
  String? get category;
  @override
  String? get message;
  @override
  String? get rideId;
  @override
  DateTime get at;

  /// Create a copy of FeedbackEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FeedbackEntryImplCopyWith<_$FeedbackEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
