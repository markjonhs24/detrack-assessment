import 'package:freezed_annotation/freezed_annotation.dart';

part 'target.freezed.dart';
part 'target.g.dart';

/// Represents a target location with coordinates
@freezed
class Target with _$Target {
  const factory Target({
    required String id,
    @JsonKey(name: 'target_lat') required double targetLat,
    @JsonKey(name: 'target_lng') required double targetLng,
  }) = _Target;

  factory Target.fromJson(Map<String, dynamic> json) => _$TargetFromJson(json);
}
