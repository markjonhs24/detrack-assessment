// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_tracking_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$LocationTrackingState {
  bool get isTracking => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  Target? get target => throw _privateConstructorUsedError;
  List<LocationReading> get readings => throw _privateConstructorUsedError;
  int? get filterCount => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  /// Create a copy of LocationTrackingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocationTrackingStateCopyWith<LocationTrackingState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationTrackingStateCopyWith<$Res> {
  factory $LocationTrackingStateCopyWith(LocationTrackingState value,
          $Res Function(LocationTrackingState) then) =
      _$LocationTrackingStateCopyWithImpl<$Res, LocationTrackingState>;
  @useResult
  $Res call(
      {bool isTracking,
      bool isLoading,
      Target? target,
      List<LocationReading> readings,
      int? filterCount,
      String? error});

  $TargetCopyWith<$Res>? get target;
}

/// @nodoc
class _$LocationTrackingStateCopyWithImpl<$Res,
        $Val extends LocationTrackingState>
    implements $LocationTrackingStateCopyWith<$Res> {
  _$LocationTrackingStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocationTrackingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isTracking = null,
    Object? isLoading = null,
    Object? target = freezed,
    Object? readings = null,
    Object? filterCount = freezed,
    Object? error = freezed,
  }) {
    return _then(_value.copyWith(
      isTracking: null == isTracking
          ? _value.isTracking
          : isTracking // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      target: freezed == target
          ? _value.target
          : target // ignore: cast_nullable_to_non_nullable
              as Target?,
      readings: null == readings
          ? _value.readings
          : readings // ignore: cast_nullable_to_non_nullable
              as List<LocationReading>,
      filterCount: freezed == filterCount
          ? _value.filterCount
          : filterCount // ignore: cast_nullable_to_non_nullable
              as int?,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of LocationTrackingState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TargetCopyWith<$Res>? get target {
    if (_value.target == null) {
      return null;
    }

    return $TargetCopyWith<$Res>(_value.target!, (value) {
      return _then(_value.copyWith(target: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LocationTrackingStateImplCopyWith<$Res>
    implements $LocationTrackingStateCopyWith<$Res> {
  factory _$$LocationTrackingStateImplCopyWith(
          _$LocationTrackingStateImpl value,
          $Res Function(_$LocationTrackingStateImpl) then) =
      __$$LocationTrackingStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isTracking,
      bool isLoading,
      Target? target,
      List<LocationReading> readings,
      int? filterCount,
      String? error});

  @override
  $TargetCopyWith<$Res>? get target;
}

/// @nodoc
class __$$LocationTrackingStateImplCopyWithImpl<$Res>
    extends _$LocationTrackingStateCopyWithImpl<$Res,
        _$LocationTrackingStateImpl>
    implements _$$LocationTrackingStateImplCopyWith<$Res> {
  __$$LocationTrackingStateImplCopyWithImpl(_$LocationTrackingStateImpl _value,
      $Res Function(_$LocationTrackingStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocationTrackingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isTracking = null,
    Object? isLoading = null,
    Object? target = freezed,
    Object? readings = null,
    Object? filterCount = freezed,
    Object? error = freezed,
  }) {
    return _then(_$LocationTrackingStateImpl(
      isTracking: null == isTracking
          ? _value.isTracking
          : isTracking // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      target: freezed == target
          ? _value.target
          : target // ignore: cast_nullable_to_non_nullable
              as Target?,
      readings: null == readings
          ? _value._readings
          : readings // ignore: cast_nullable_to_non_nullable
              as List<LocationReading>,
      filterCount: freezed == filterCount
          ? _value.filterCount
          : filterCount // ignore: cast_nullable_to_non_nullable
              as int?,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$LocationTrackingStateImpl extends _LocationTrackingState {
  const _$LocationTrackingStateImpl(
      {this.isTracking = false,
      this.isLoading = false,
      this.target,
      final List<LocationReading> readings = const [],
      this.filterCount,
      this.error})
      : _readings = readings,
        super._();

  @override
  @JsonKey()
  final bool isTracking;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  final Target? target;
  final List<LocationReading> _readings;
  @override
  @JsonKey()
  List<LocationReading> get readings {
    if (_readings is EqualUnmodifiableListView) return _readings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_readings);
  }

  @override
  final int? filterCount;
  @override
  final String? error;

  @override
  String toString() {
    return 'LocationTrackingState(isTracking: $isTracking, isLoading: $isLoading, target: $target, readings: $readings, filterCount: $filterCount, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationTrackingStateImpl &&
            (identical(other.isTracking, isTracking) ||
                other.isTracking == isTracking) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.target, target) || other.target == target) &&
            const DeepCollectionEquality().equals(other._readings, _readings) &&
            (identical(other.filterCount, filterCount) ||
                other.filterCount == filterCount) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isTracking, isLoading, target,
      const DeepCollectionEquality().hash(_readings), filterCount, error);

  /// Create a copy of LocationTrackingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationTrackingStateImplCopyWith<_$LocationTrackingStateImpl>
      get copyWith => __$$LocationTrackingStateImplCopyWithImpl<
          _$LocationTrackingStateImpl>(this, _$identity);
}

abstract class _LocationTrackingState extends LocationTrackingState {
  const factory _LocationTrackingState(
      {final bool isTracking,
      final bool isLoading,
      final Target? target,
      final List<LocationReading> readings,
      final int? filterCount,
      final String? error}) = _$LocationTrackingStateImpl;
  const _LocationTrackingState._() : super._();

  @override
  bool get isTracking;
  @override
  bool get isLoading;
  @override
  Target? get target;
  @override
  List<LocationReading> get readings;
  @override
  int? get filterCount;
  @override
  String? get error;

  /// Create a copy of LocationTrackingState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationTrackingStateImplCopyWith<_$LocationTrackingStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
