/// Response model for AI assistant messages
class AiAssistantResponse {
  const AiAssistantResponse({
    required this.message,
    required this.isComplete,
    this.suggestions,
  });

  final String message;
  final bool isComplete;
  final List<String>? suggestions;

  factory AiAssistantResponse.fromJson(Map<String, dynamic> json) {
    return AiAssistantResponse(
      message: (json['message'] ?? '').toString(),
      isComplete: json['isComplete'] as bool? ?? true,
      suggestions: (json['suggestions'] as List?)
          ?.map((e) => e.toString())
          .toList(),
    );
  }
}

/// On-device responses for the Medin assistant.
class AiAssistantRepository {
  Future<AiAssistantResponse> sendMessage({
    required String message,
    String? conversationId,
    Map<String, dynamic>? context,
  }) async {
    return AiAssistantResponse(
      message: _localResponse(message),
      isComplete: true,
      suggestions: const [
        'Review the medicine label',
        'Speak with a pharmacist',
      ],
    );
  }

  Future<String> startConversation({
    Map<String, dynamic>? initialContext,
  }) async {
    return 'local-conversation';
  }

  Future<List<AiAssistantMessage>> getConversationHistory(
    String conversationId,
  ) async {
    return const [];
  }

  Future<void> clearConversation(String conversationId) async {
    return;
  }

  String _localResponse(String message) {
    final normalized = message.toLowerCase();
    if (normalized.contains('refill')) {
      return 'Check how many doses you have left and request a refill before you run out. A pharmacist can confirm the best timing for your prescription.';
    }
    if (normalized.contains('medicine') || normalized.contains('medication')) {
      return 'For medicine guidance, follow the label and prescription directions. A pharmacist can help with dosage, interactions, and side effects.';
    }
    return 'I can provide general health information in this offline demo. For symptoms, diagnosis, or urgent concerns, please consult a qualified clinician.';
  }
}

/// Model for a single message in the conversation history
class AiAssistantMessage {
  const AiAssistantMessage({
    required this.id,
    required this.message,
    required this.isUser,
    required this.timestamp,
  });

  final String id;
  final String message;
  final bool isUser;
  final DateTime timestamp;

  factory AiAssistantMessage.fromJson(Map<String, dynamic> json) {
    return AiAssistantMessage(
      id: (json['id'] ?? '').toString(),
      message: (json['message'] ?? '').toString(),
      isUser: json['isUser'] as bool? ?? false,
      timestamp: _parseDateTime(json['timestamp']),
    );
  }

  static DateTime _parseDateTime(dynamic value) {
    if (value is String) {
      return DateTime.tryParse(value) ?? DateTime.now();
    }
    if (value is int) {
      return DateTime.fromMillisecondsSinceEpoch(value);
    }
    return DateTime.now();
  }
}
