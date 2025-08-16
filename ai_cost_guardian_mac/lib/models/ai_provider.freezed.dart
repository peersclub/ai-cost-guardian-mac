// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AIProvider _$AIProviderFromJson(Map<String, dynamic> json) {
  return _AIProvider.fromJson(json);
}

/// @nodoc
mixin _$AIProvider {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  AIProviderType get type => throw _privateConstructorUsedError;
  String get apiKey => throw _privateConstructorUsedError;
  String? get baseUrl => throw _privateConstructorUsedError;
  String? get organizationId => throw _privateConstructorUsedError;
  Map<String, double> get pricing =>
      throw _privateConstructorUsedError; // Model name -> price per 1K tokens
  bool get isActive => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;

  /// Serializes this AIProvider to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AIProvider
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AIProviderCopyWith<AIProvider> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AIProviderCopyWith<$Res> {
  factory $AIProviderCopyWith(
    AIProvider value,
    $Res Function(AIProvider) then,
  ) = _$AIProviderCopyWithImpl<$Res, AIProvider>;
  @useResult
  $Res call({
    String id,
    String name,
    AIProviderType type,
    String apiKey,
    String? baseUrl,
    String? organizationId,
    Map<String, double> pricing,
    bool isActive,
    DateTime createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? metadata,
  });
}

/// @nodoc
class _$AIProviderCopyWithImpl<$Res, $Val extends AIProvider>
    implements $AIProviderCopyWith<$Res> {
  _$AIProviderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AIProvider
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? apiKey = null,
    Object? baseUrl = freezed,
    Object? organizationId = freezed,
    Object? pricing = null,
    Object? isActive = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? metadata = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as AIProviderType,
            apiKey: null == apiKey
                ? _value.apiKey
                : apiKey // ignore: cast_nullable_to_non_nullable
                      as String,
            baseUrl: freezed == baseUrl
                ? _value.baseUrl
                : baseUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            organizationId: freezed == organizationId
                ? _value.organizationId
                : organizationId // ignore: cast_nullable_to_non_nullable
                      as String?,
            pricing: null == pricing
                ? _value.pricing
                : pricing // ignore: cast_nullable_to_non_nullable
                      as Map<String, double>,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            metadata: freezed == metadata
                ? _value.metadata
                : metadata // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AIProviderImplCopyWith<$Res>
    implements $AIProviderCopyWith<$Res> {
  factory _$$AIProviderImplCopyWith(
    _$AIProviderImpl value,
    $Res Function(_$AIProviderImpl) then,
  ) = __$$AIProviderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    AIProviderType type,
    String apiKey,
    String? baseUrl,
    String? organizationId,
    Map<String, double> pricing,
    bool isActive,
    DateTime createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? metadata,
  });
}

/// @nodoc
class __$$AIProviderImplCopyWithImpl<$Res>
    extends _$AIProviderCopyWithImpl<$Res, _$AIProviderImpl>
    implements _$$AIProviderImplCopyWith<$Res> {
  __$$AIProviderImplCopyWithImpl(
    _$AIProviderImpl _value,
    $Res Function(_$AIProviderImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AIProvider
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? apiKey = null,
    Object? baseUrl = freezed,
    Object? organizationId = freezed,
    Object? pricing = null,
    Object? isActive = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? metadata = freezed,
  }) {
    return _then(
      _$AIProviderImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as AIProviderType,
        apiKey: null == apiKey
            ? _value.apiKey
            : apiKey // ignore: cast_nullable_to_non_nullable
                  as String,
        baseUrl: freezed == baseUrl
            ? _value.baseUrl
            : baseUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        organizationId: freezed == organizationId
            ? _value.organizationId
            : organizationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        pricing: null == pricing
            ? _value._pricing
            : pricing // ignore: cast_nullable_to_non_nullable
                  as Map<String, double>,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        metadata: freezed == metadata
            ? _value._metadata
            : metadata // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AIProviderImpl implements _AIProvider {
  const _$AIProviderImpl({
    required this.id,
    required this.name,
    required this.type,
    required this.apiKey,
    this.baseUrl,
    this.organizationId,
    required final Map<String, double> pricing,
    required this.isActive,
    required this.createdAt,
    this.updatedAt,
    final Map<String, dynamic>? metadata,
  }) : _pricing = pricing,
       _metadata = metadata;

  factory _$AIProviderImpl.fromJson(Map<String, dynamic> json) =>
      _$$AIProviderImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final AIProviderType type;
  @override
  final String apiKey;
  @override
  final String? baseUrl;
  @override
  final String? organizationId;
  final Map<String, double> _pricing;
  @override
  Map<String, double> get pricing {
    if (_pricing is EqualUnmodifiableMapView) return _pricing;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_pricing);
  }

  // Model name -> price per 1K tokens
  @override
  final bool isActive;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;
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
  String toString() {
    return 'AIProvider(id: $id, name: $name, type: $type, apiKey: $apiKey, baseUrl: $baseUrl, organizationId: $organizationId, pricing: $pricing, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AIProviderImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.apiKey, apiKey) || other.apiKey == apiKey) &&
            (identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl) &&
            (identical(other.organizationId, organizationId) ||
                other.organizationId == organizationId) &&
            const DeepCollectionEquality().equals(other._pricing, _pricing) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    type,
    apiKey,
    baseUrl,
    organizationId,
    const DeepCollectionEquality().hash(_pricing),
    isActive,
    createdAt,
    updatedAt,
    const DeepCollectionEquality().hash(_metadata),
  );

  /// Create a copy of AIProvider
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AIProviderImplCopyWith<_$AIProviderImpl> get copyWith =>
      __$$AIProviderImplCopyWithImpl<_$AIProviderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AIProviderImplToJson(this);
  }
}

abstract class _AIProvider implements AIProvider {
  const factory _AIProvider({
    required final String id,
    required final String name,
    required final AIProviderType type,
    required final String apiKey,
    final String? baseUrl,
    final String? organizationId,
    required final Map<String, double> pricing,
    required final bool isActive,
    required final DateTime createdAt,
    final DateTime? updatedAt,
    final Map<String, dynamic>? metadata,
  }) = _$AIProviderImpl;

  factory _AIProvider.fromJson(Map<String, dynamic> json) =
      _$AIProviderImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  AIProviderType get type;
  @override
  String get apiKey;
  @override
  String? get baseUrl;
  @override
  String? get organizationId;
  @override
  Map<String, double> get pricing; // Model name -> price per 1K tokens
  @override
  bool get isActive;
  @override
  DateTime get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  Map<String, dynamic>? get metadata;

  /// Create a copy of AIProvider
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AIProviderImplCopyWith<_$AIProviderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
