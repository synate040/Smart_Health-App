enum SuggestionCategory {
  movement,
  hydration,
  breathing,
  posture,
  rest,
  reflection,
}

class Suggestion {
  final String id;
  final SuggestionCategory category;
  final String title;
  final String description;
  final Duration duration; // Should be under 5 minutes
  final int difficultyScore; // 1-5, adapted over time
  final TimeOfDay? recommendedTime;
  final String? icon;

  Suggestion({
    required this.id,
    required this.category,
    required this.title,
    required this.description,
    required this.duration,
    this.difficultyScore = 1,
    this.recommendedTime,
    this.icon,
  });

  Suggestion copyWith({
    String? id,
    SuggestionCategory? category,
    String? title,
    String? description,
    Duration? duration,
    int? difficultyScore,
    TimeOfDay? recommendedTime,
    String? icon,
  }) {
    return Suggestion(
      id: id ?? this.id,
      category: category ?? this.category,
      title: title ?? this.title,
      description: description ?? this.description,
      duration: duration ?? this.duration,
      difficultyScore: difficultyScore ?? this.difficultyScore,
      recommendedTime: recommendedTime ?? this.recommendedTime,
      icon: icon ?? this.icon,
    );
  }
}

enum InteractionType { completed, skipped, ignored }

class SuggestionLog {
  final String id;
  final String suggestionId;
  final String userId;
  final DateTime timestamp;
  final InteractionType interactionType;
  final int? durationSeconds; // Actual time spent if completed
  final String? note;

  SuggestionLog({
    required this.id,
    required this.suggestionId,
    required this.userId,
    required this.timestamp,
    required this.interactionType,
    this.durationSeconds,
    this.note,
  });

  bool get wasCompleted => interactionType == InteractionType.completed;
  bool get wasSkipped => interactionType == InteractionType.skipped;
  bool get wasIgnored => interactionType == InteractionType.ignored;
}

class DailyBehaviorPattern {
  final DateTime date;
  final List<SuggestionLog> logs;

  DailyBehaviorPattern({required this.date, required this.logs});

  double get completionRate {
    if (logs.isEmpty) return 0;
    final completed = logs.where((log) => log.wasCompleted).length;
    return completed / logs.length;
  }

  List<SuggestionLog> get morningLogs =>
      logs.where((log) => log.timestamp.hour < 12).toList();
  List<SuggestionLog> get afternoonLogs => logs
      .where((log) => log.timestamp.hour >= 12 && log.timestamp.hour < 18)
      .toList();
  List<SuggestionLog> get eveningLogs =>
      logs.where((log) => log.timestamp.hour >= 18).toList();
}

class TimeOfDay {
  final int hour;
  final int minute;

  TimeOfDay({required this.hour, required this.minute});

  @override
  String toString() =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
}
