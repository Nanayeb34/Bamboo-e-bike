// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'station.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Station _$StationFromJson(Map<String, dynamic> json) {
  return _Station.fromJson(json);
}

/// @nodoc
mixin _$Station {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get bikes => throw _privateConstructorUsedError;
  int get accessible => throw _privateConstructorUsedError;

  /// Serializes this Station to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Station
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StationCopyWith<Station> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StationCopyWith<$Res> {
  factory $StationCopyWith(Station value, $Res Function(Station) then) =
      _$StationCopyWithImpl<$Res, Station>;
  @useResult
  $Res call({String id, String name, int bikes, int accessible});
}

/// @nodoc
class _$StationCopyWithImpl<$Res, $Val extends Station>
    implements $StationCopyWith<$Res> {
  _$StationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Station
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? bikes = null,
    Object? accessible = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      bikes: null == bikes
          ? _value.bikes
          : bikes // ignore: cast_nullable_to_non_nullable
              as int,
      accessible: null == accessible
          ? _value.accessible
          : accessible // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StationImplCopyWith<$Res> implements $StationCopyWith<$Res> {
  factory _$$StationImplCopyWith(
          _$StationImpl value, $Res Function(_$StationImpl) then) =
      __$$StationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, int bikes, int accessible});
}

/// @nodoc
class __$$StationImplCopyWithImpl<$Res>
    extends _$StationCopyWithImpl<$Res, _$StationImpl>
    implements _$$StationImplCopyWith<$Res> {
  __$$StationImplCopyWithImpl(
      _$StationImpl _value, $Res Function(_$StationImpl) _then)
      : super(_value, _then);

  /// Create a copy of Station
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? bikes = null,
    Object? accessible = null,
  }) {
    return _then(_$StationImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      bikes: null == bikes
          ? _value.bikes
          : bikes // ignore: cast_nullable_to_non_nullable
              as int,
      accessible: null == accessible
          ? _value.accessible
          : accessible // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StationImpl implements _Station {
  const _$StationImpl(
      {required this.id,
      required this.name,
      this.bikes = 0,
      this.accessible = 0});

  factory _$StationImpl.fromJson(Map<String, dynamic> json) =>
      _$$StationImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey()
  final int bikes;
  @override
  @JsonKey()
  final int accessible;

  @override
  String toString() {
    return 'Station(id: $id, name: $name, bikes: $bikes, accessible: $accessible)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.bikes, bikes) || other.bikes == bikes) &&
            (identical(other.accessible, accessible) ||
                other.accessible == accessible));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, bikes, accessible);

  /// Create a copy of Station
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StationImplCopyWith<_$StationImpl> get copyWith =>
      __$$StationImplCopyWithImpl<_$StationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StationImplToJson(
      this,
    );
  }
}

abstract class _Station implements Station {
  const factory _Station(
      {required final String id,
      required final String name,
      final int bikes,
      final int accessible}) = _$StationImpl;

  factory _Station.fromJson(Map<String, dynamic> json) = _$StationImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  int get bikes;
  @override
  int get accessible;

  /// Create a copy of Station
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StationImplCopyWith<_$StationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Bike _$BikeFromJson(Map<String, dynamic> json) {
  return _Bike.fromJson(json);
}

/// @nodoc
mixin _$Bike {
  String get id => throw _privateConstructorUsedError;
  String get stationId => throw _privateConstructorUsedError;
  int get battery => throw _privateConstructorUsedError;
  bool get accessible => throw _privateConstructorUsedError;

  /// Serializes this Bike to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Bike
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BikeCopyWith<Bike> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BikeCopyWith<$Res> {
  factory $BikeCopyWith(Bike value, $Res Function(Bike) then) =
      _$BikeCopyWithImpl<$Res, Bike>;
  @useResult
  $Res call({String id, String stationId, int battery, bool accessible});
}

/// @nodoc
class _$BikeCopyWithImpl<$Res, $Val extends Bike>
    implements $BikeCopyWith<$Res> {
  _$BikeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Bike
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? stationId = null,
    Object? battery = null,
    Object? accessible = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      stationId: null == stationId
          ? _value.stationId
          : stationId // ignore: cast_nullable_to_non_nullable
              as String,
      battery: null == battery
          ? _value.battery
          : battery // ignore: cast_nullable_to_non_nullable
              as int,
      accessible: null == accessible
          ? _value.accessible
          : accessible // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BikeImplCopyWith<$Res> implements $BikeCopyWith<$Res> {
  factory _$$BikeImplCopyWith(
          _$BikeImpl value, $Res Function(_$BikeImpl) then) =
      __$$BikeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String stationId, int battery, bool accessible});
}

/// @nodoc
class __$$BikeImplCopyWithImpl<$Res>
    extends _$BikeCopyWithImpl<$Res, _$BikeImpl>
    implements _$$BikeImplCopyWith<$Res> {
  __$$BikeImplCopyWithImpl(_$BikeImpl _value, $Res Function(_$BikeImpl) _then)
      : super(_value, _then);

  /// Create a copy of Bike
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? stationId = null,
    Object? battery = null,
    Object? accessible = null,
  }) {
    return _then(_$BikeImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      stationId: null == stationId
          ? _value.stationId
          : stationId // ignore: cast_nullable_to_non_nullable
              as String,
      battery: null == battery
          ? _value.battery
          : battery // ignore: cast_nullable_to_non_nullable
              as int,
      accessible: null == accessible
          ? _value.accessible
          : accessible // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BikeImpl implements _Bike {
  const _$BikeImpl(
      {required this.id,
      required this.stationId,
      this.battery = 0,
      this.accessible = false});

  factory _$BikeImpl.fromJson(Map<String, dynamic> json) =>
      _$$BikeImplFromJson(json);

  @override
  final String id;
  @override
  final String stationId;
  @override
  @JsonKey()
  final int battery;
  @override
  @JsonKey()
  final bool accessible;

  @override
  String toString() {
    return 'Bike(id: $id, stationId: $stationId, battery: $battery, accessible: $accessible)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BikeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.stationId, stationId) ||
                other.stationId == stationId) &&
            (identical(other.battery, battery) || other.battery == battery) &&
            (identical(other.accessible, accessible) ||
                other.accessible == accessible));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, stationId, battery, accessible);

  /// Create a copy of Bike
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BikeImplCopyWith<_$BikeImpl> get copyWith =>
      __$$BikeImplCopyWithImpl<_$BikeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BikeImplToJson(
      this,
    );
  }
}

abstract class _Bike implements Bike {
  const factory _Bike(
      {required final String id,
      required final String stationId,
      final int battery,
      final bool accessible}) = _$BikeImpl;

  factory _Bike.fromJson(Map<String, dynamic> json) = _$BikeImpl.fromJson;

  @override
  String get id;
  @override
  String get stationId;
  @override
  int get battery;
  @override
  bool get accessible;

  /// Create a copy of Bike
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BikeImplCopyWith<_$BikeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
