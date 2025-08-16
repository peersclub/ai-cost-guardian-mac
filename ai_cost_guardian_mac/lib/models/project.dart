import 'package:freezed_annotation/freezed_annotation.dart';

part 'project.freezed.dart';
part 'project.g.dart';

@freezed
class Project with _$Project {
  const factory Project({
    required String id,
    required String name,
    String? description,
    required double budget,
    required double spent,
    required DateTime createdAt,
    DateTime? updatedAt,
    required bool isActive,
    String? color,
    Map<String, dynamic>? metadata,
  }) = _Project;

  factory Project.fromJson(Map<String, dynamic> json) =>
      _$ProjectFromJson(json);
}