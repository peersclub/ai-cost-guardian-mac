import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai_provider.freezed.dart';
part 'ai_provider.g.dart';

enum AIProviderType {
  openai,
  anthropic,
  google,
  grok,
  custom,
}

@freezed
class AIProvider with _$AIProvider {
  const factory AIProvider({
    required String id,
    required String name,
    required AIProviderType type,
    required String apiKey,
    String? baseUrl,
    String? organizationId,
    required Map<String, double> pricing, // Model name -> price per 1K tokens
    required bool isActive,
    required DateTime createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? metadata,
  }) = _AIProvider;

  factory AIProvider.fromJson(Map<String, dynamic> json) =>
      _$AIProviderFromJson(json);

  static Map<String, double> getDefaultPricing(AIProviderType type) {
    switch (type) {
      case AIProviderType.openai:
        return {
          'gpt-4o': 0.005, // $5 per 1M input tokens
          'gpt-4o-completion': 0.015, // $15 per 1M output tokens
          'gpt-4-turbo': 0.01,
          'gpt-4-turbo-completion': 0.03,
          'gpt-3.5-turbo': 0.0005,
          'gpt-3.5-turbo-completion': 0.0015,
        };
      case AIProviderType.anthropic:
        return {
          'claude-3-opus': 0.015,
          'claude-3-opus-completion': 0.075,
          'claude-3-sonnet': 0.003,
          'claude-3-sonnet-completion': 0.015,
          'claude-3-haiku': 0.00025,
          'claude-3-haiku-completion': 0.00125,
        };
      case AIProviderType.google:
        return {
          'gemini-pro': 0.00025,
          'gemini-pro-completion': 0.0005,
          'gemini-ultra': 0.007,
          'gemini-ultra-completion': 0.021,
        };
      case AIProviderType.grok:
        return {
          'grok-1': 0.01,
          'grok-1-completion': 0.03,
        };
      case AIProviderType.custom:
        return {};
    }
  }
}