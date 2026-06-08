// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_reading.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$LocationReading {
  DateTime get timestamp => throw _privateConstructorUsedError;
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  double get distance => throw _privateConstructorUsedError;

  /// Create a copy of LocationReading
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocationReadingCopyWith<LocationReading> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationReadingCopyWith<$Res> {
  factory $LocationReadingCopyWith(
          LocationReading value, $Res Function(LocationReading) then) =
      _$LocationReadingCopyWithImpl<$Res, LocationReading>;
  @useResult
  $Res call(
      {DateTime timestamp, double latitude, double longitude, double distance});
}

/// @nodoc
class _$LocationReadingCopyWithImpl<$Res, $Val extends LocationReading>
    implements $LocationReadingCopyWith<$Res> {
  _$LocationReadingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocationReading
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? distance = null,
  }) {
    return _then(_value.copyWith(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      distance: null == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LocationReadingImplCopyWith<$Res>
    implements $LocationReadingCopyWith<$Res> {
  factory _$$LocationReadingImplCopyWith(_$LocationReadingImpl value,
          $Res Function(_$LocationReadingImpl) then) =
      __$$LocationReadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DateTime timestamp, double latitude, double longitude, double distance});
}

/// @nodoc
class __$$LocationReadingImplCopyWithImpl<$Res>
    extends _$LocationReadingCopyWithImpl<$Res, _$LocationReadingImpl>
    implements _$$LocationReadingImplCopyWith<$Res> {
  __$$LocationReadingImplCopyWithImpl(
      _$LocationReadingImpl _value, $Res Function(_$LocationReadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocationReading
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? distance = null,
  }) {
    return _then(_$LocationReadingImpl(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      distance: null == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

class _$LocationReadingImpl implements _LocationReading {
  const _$LocationReadingImpl(
      {required this.timestamp,
      required this.latitude,
      required this.longitude,
      required this.distance});

  @override
  final DateTime timestamp;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final double distance;

  @override
  String toString() {
    return 'LocationReading(timestamp: $timestamp, latitude: $latitude, longitude: $longitude, distance: $distance)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationReadingImpl &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.distance, distance) ||
                other.distance == distance));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, timestamp, latitude, longitude, distance);

  /// Create a copy of LocationReading
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationReadingImplCopyWith<_$LocationReadingImpl> get copyWith =>
      __$$LocationReadingImplCopyWithImpl<_$LocationReadingImpl>(
          this, _$identity);
}

abstract class _LocationReading implements LocationReading {
  const factory _LocationReading(
      {required final DateTime timestamp,
      required final double latitude,
      required final double longitude,
      required final double distance}) = _$LocationReadingImpl;

  @override
  DateTime get timestamp;
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  double get distance;

  /// Create a copy of LocationReading
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationReadingImplCopyWith<_$LocationReadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
