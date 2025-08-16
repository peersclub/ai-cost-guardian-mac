// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'usage_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UsageRecord _$UsageRecordFromJson(Map<String, dynamic> json) {
  return _UsageRecord.fromJson(json);
}

/// @nodoc
mixin _$UsageRecord {
  String get id => throw _privateConstructorUsedError;
  String get providerId => throw _privateConstructorUsedError;
  String get providerName => throw _privateConstructorUsedError;
  String get model => throw _privateConstructorUsedError;
  int get promptTokens => throw _privateConstructorUsedError;
  int get completionTokens => throw _privateConstructorUsedError;
  int get totalTokens => throw _privateConstructorUsedError;
  double get cost => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  String? get projectId => throw _privateConstructorUsedError;
  String? get projectName => throw _privateConstructorUsedError;
  String? get endpoint => throw _privateConstructorUsedError;
  String? get requestId => throw _privateConstructorUsedError;
  int? get statusCode => throw _privateConstructorUsedError;
  double? get latencyMs => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  /// Serializes this UsageRecord to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UsageRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UsageRecordCopyWith<UsageRecord> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UsageRecordCopyWith<$Res> {
  factory $UsageRecordCopyWith(
    UsageRecord value,
    $Res Function(UsageRecord) then,
  ) = _$UsageRecordCopyWithImpl<$Res, UsageRecord>;
  @useResult
  $Res call({
    String id,
    String providerId,
    String providerName,
    String model,
    int promptTokens,
    int completionTokens,
    int totalTokens,
    double cost,
    DateTime timestamp,
    String? projectId,
    String? projectName,
    String? endpoint,
    String? requestId,
    int? statusCode,
    double? latencyMs,
    Map<String, dynamic>? metadata,
    String? error,
  });
}

/// @nodoc
class _$UsageRecordCopyWithImpl<$Res, $Val extends UsageRecord>
    implements $UsageRecordCopyWith<$Res> {
  _$UsageRecordCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UsageRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? providerId = null,
    Object? providerName = null,
    Object? model = null,
    Object? promptTokens = null,
    Object? completionTokens = null,
    Object? totalTokens = null,
    Object? cost = null,
    Object? timestamp = null,
    Object? projectId = freezed,
    Object? projectName = freezed,
    Object? endpoint = freezed,
    Object? requestId = freezed,
    Object? statusCode = freezed,
    Object? latencyMs = freezed,
    Object? metadata = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            providerId: null == providerId
                ? _value.providerId
                : providerId // ignore: cast_nullable_to_non_nullable
                      as String,
            providerName: null == providerName
                ? _value.providerName
                : providerName // ignore: cast_nullable_to_non_nullable
                      as String,
            model: null == model
                ? _value.model
                : model // ignore: cast_nullable_to_non_nullable
                      as String,
            promptTokens: null == promptTokens
                ? _value.promptTokens
                : promptTokens // ignore: cast_nullable_to_non_nullable
                      as int,
            completionTokens: null == completionTokens
                ? _value.completionTokens
                : completionTokens // ignore: cast_nullable_to_non_nullable
                      as int,
            totalTokens: null == totalTokens
                ? _value.totalTokens
                : totalTokens // ignore: cast_nullable_to_non_nullable
                      as int,
            cost: null == cost
                ? _value.cost
                : cost // ignore: cast_nullable_to_non_nullable
                      as double,
            timestamp: null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            projectId: freezed == projectId
                ? _value.projectId
                : projectId // ignore: cast_nullable_to_non_nullable
                      as String?,
            projectName: freezed == projectName
                ? _value.projectName
                : projectName // ignore: cast_nullable_to_non_nullable
                      as String?,
            endpoint: freezed == endpoint
                ? _value.endpoint
                : endpoint // ignore: cast_nullable_to_non_nullable
                      as String?,
            requestId: freezed == requestId
                ? _value.requestId
                : requestId // ignore: cast_nullable_to_non_nullable
                      as String?,
            statusCode: freezed == statusCode
                ? _value.statusCode
                : statusCode // ignore: cast_nullable_to_non_nullable
                      as int?,
            latencyMs: freezed == latencyMs
                ? _value.latencyMs
                : latencyMs // ignore: cast_nullable_to_non_nullable
                      as double?,
            metadata: freezed == metadata
                ? _value.metadata
                : metadata // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UsageRecordImplCopyWith<$Res>
    implements $UsageRecordCopyWith<$Res> {
  factory _$$UsageRecordImplCopyWith(
    _$UsageRecordImpl value,
    $Res Function(_$UsageRecordImpl) then,
  ) = __$$UsageRecordImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String providerId,
    String providerName,
    String model,
    int promptTokens,
    int completionTokens,
    int totalTokens,
    double cost,
    DateTime timestamp,
    String? projectId,
    String? projectName,
    String? endpoint,
    String? requestId,
    int? statusCode,
    double? latencyMs,
    Map<String, dynamic>? metadata,
    String? error,
  });
}

/// @nodoc
class __$$UsageRecordImplCopyWithImpl<$Res>
    extends _$UsageRecordCopyWithImpl<$Res, _$UsageRecordImpl>
    implements _$$UsageRecordImplCopyWith<$Res> {
  __$$UsageRecordImplCopyWithImpl(
    _$UsageRecordImpl _value,
    $Res Function(_$UsageRecordImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UsageRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? providerId = null,
    Object? providerName = null,
    Object? model = null,
    Object? promptTokens = null,
    Object? completionTokens = null,
    Object? totalTokens = null,
    Object? cost = null,
    Object? timestamp = null,
    Object? projectId = freezed,
    Object? projectName = freezed,
    Object? endpoint = freezed,
    Object? requestId = freezed,
    Object? statusCode = freezed,
    Object? latencyMs = freezed,
    Object? metadata = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _$UsageRecordImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        providerId: null == providerId
            ? _value.providerId
            : providerId // ignore: cast_nullable_to_non_nullable
                  as String,
        providerName: null == providerName
            ? _value.providerName
            : providerName // ignore: cast_nullable_to_non_nullable
                  as String,
        model: null == model
            ? _value.model
            : model // ignore: cast_nullable_to_non_nullable
                  as String,
        promptTokens: null == promptTokens
            ? _value.promptTokens
            : promptTokens // ignore: cast_nullable_to_non_nullable
                  as int,
        completionTokens: null == completionTokens
            ? _value.completionTokens
            : completionTokens // ignore: cast_nullable_to_non_nullable
                  as int,
        totalTokens: null == totalTokens
            ? _value.totalTokens
            : totalTokens // ignore: cast_nullable_to_non_nullable
                  as int,
        cost: null == cost
            ? _value.cost
            : cost // ignore: cast_nullable_to_non_nullable
                  as double,
        timestamp: null == timestamp
            ? _value.timestamp
            : timestamp // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        projectId: freezed == projectId
            ? _value.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectName: freezed == projectName
            ? _value.projectName
            : projectName // ignore: cast_nullable_to_non_nullable
                  as String?,
        endpoint: freezed == endpoint
            ? _value.endpoint
            : endpoint // ignore: cast_nullable_to_non_nullable
                  as String?,
        requestId: freezed == requestId
            ? _value.requestId
            : requestId // ignore: cast_nullable_to_non_nullable
                  as String?,
        statusCode: freezed == statusCode
            ? _value.statusCode
            : statusCode // ignore: cast_nullable_to_non_nullable
                  as int?,
        latencyMs: freezed == latencyMs
            ? _value.latencyMs
            : latencyMs // ignore: cast_nullable_to_non_nullable
                  as double?,
        metadata: freezed == metadata
            ? _value._metadata
            : metadata // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UsageRecordImpl implements _UsageRecord {
  const _$UsageRecordImpl({
    required this.id,
    required this.providerId,
    required this.providerName,
    required this.model,
    required this.promptTokens,
    required this.completionTokens,
    required this.totalTokens,
    required this.cost,
    required this.timestamp,
    this.projectId,
    this.projectName,
    this.endpoint,
    this.requestId,
    this.statusCode,
    this.latencyMs,
    final Map<String, dynamic>? metadata,
    this.error,
  }) : _metadata = metadata;

  factory _$UsageRecordImpl.fromJson(Map<String, dynamic> json) =>
      _$$UsageRecordImplFromJson(json);

  @override
  final String id;
  @override
  final String providerId;
  @override
  final String providerName;
  @override
  final String model;
  @override
  final int promptTokens;
  @override
  final int completionTokens;
  @override
  final int totalTokens;
  @override
  final double cost;
  @override
  final DateTime timestamp;
  @override
  final String? projectId;
  @override
  final String? projectName;
  @override
  final String? endpoint;
  @override
  final String? requestId;
  @override
  final int? statusCode;
  @override
  final double? latencyMs;
  final Map<String, dynamic>? _metadata;
  @override
  Map<String, dynamic>? get metadata {
    final value = _metadata;
    if (value == null) return null;
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final String? error;

  @override
  String toString() {
    return 'UsageRecord(id: $id, providerId: $providerId, providerName: $providerName, model: $model, promptTokens: $promptTokens, completionTokens: $completionTokens, totalTokens: $totalTokens, cost: $cost, timestamp: $timestamp, projectId: $projectId, projectName: $projectName, endpoint: $endpoint, requestId: $requestId, statusCode: $statusCode, latencyMs: $latencyMs, metadata: $metadata, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UsageRecordImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.providerId, providerId) ||
                other.providerId == providerId) &&
            (identical(other.providerName, providerName) ||
                other.providerName == providerName) &&
            (identical(other.model, model) || other.model == model) &&
            (identical(other.promptTokens, promptTokens) ||
                other.promptTokens == promptTokens) &&
            (identical(other.completionTokens, completionTokens) ||
                other.completionTokens == completionTokens) &&
            (identical(other.totalTokens, totalTokens) ||
                other.totalTokens == totalTokens) &&
            (identical(other.cost, cost) || other.cost == cost) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName) &&
            (identical(other.endpoint, endpoint) ||
                other.endpoint == endpoint) &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.latencyMs, latencyMs) ||
                other.latencyMs == latencyMs) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata) &&
            (identical(other.error, error) || other.error == error));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    providerId,
    providerName,
    model,
    promptTokens,
    completionTokens,
    totalTokens,
    cost,
    timestamp,
    projectId,
    projectName,
    endpoint,
    requestId,
    statusCode,
    latencyMs,
    const DeepCollectionEquality().hash(_metadata),
    error,
  );

  /// Create a copy of UsageRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UsageRecordImplCopyWith<_$UsageRecordImpl> get copyWith =>
      __$$UsageRecordImplCopyWithImpl<_$UsageRecordImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UsageRecordImplToJson(this);
  }
}

abstract class _UsageRecord implements UsageRecord {
  const factory _UsageRecord({
    required final String id,
    required final String providerId,
    required final String providerName,
    required final String model,
    required final int promptTokens,
    required final int completionTokens,
    required final int totalTokens,
    required final double cost,
    required final DateTime timestamp,
    final String? projectId,
    final String? projectName,
    final String? endpoint,
    final String? requestId,
    final int? statusCode,
    final double? latencyMs,
    final Map<String, dynamic>? metadata,
    final String? error,
  }) = _$UsageRecordImpl;

  factory _UsageRecord.fromJson(Map<String, dynamic> json) =
      _$UsageRecordImpl.fromJson;

  @override
  String get id;
  @override
  String get providerId;
  @override
  String get providerName;
  @override
  String get model;
  @override
  int get promptTokens;
  @override
  int get completionTokens;
  @override
  int get totalTokens;
  @override
  double get cost;
  @override
  DateTime get timestamp;
  @override
  String? get projectId;
  @override
  String? get projectName;
  @override
  String? get endpoint;
  @override
  String? get requestId;
  @override
  int? get statusCode;
  @override
  double? get latencyMs;
  @override
  Map<String, dynamic>? get metadata;
  @override
  String? get error;

  /// Create a copy of UsageRecord
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UsageRecordImplCopyWith<_$UsageRecordImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
