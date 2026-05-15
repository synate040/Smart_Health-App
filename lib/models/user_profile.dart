class UserProfile {
  final String id;
  final String? name;
  final SleepQuality sleepQuality;
  final StressLevel stressLevel;
  final ActivityLevel activityLevel;
  final HydrationHabits hydrationHabits;
  final ScheduleFlexibility scheduleFlexibility;
  final DateTime createdAt;
  final DateTime? lastUpdated;

  UserProfile({
    required this.id,
    this.name,
    this.sleepQuality = SleepQuality.moderate,
    this.stressLevel = StressLevel.moderate,
    this.activityLevel = ActivityLevel.moderate,
    this.hydrationHabits = HydrationHabits.moderate,
    this.scheduleFlexibility = ScheduleFlexibility.moderate,
    required this.createdAt,
    this.lastUpdated,
  });

  UserProfile copyWith({
    String? id,
    String? name,
    SleepQuality? sleepQuality,
    StressLevel? stressLevel,
    ActivityLevel? activityLevel,
    HydrationHabits? hydrationHabits,
    ScheduleFlexibility? scheduleFlexibility,
    DateTime? createdAt,
    DateTime? lastUpdated,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      sleepQuality: sleepQuality ?? this.sleepQuality,
      stressLevel: stressLevel ?? this.stressLevel,
      activityLevel: activityLevel ?? this.activityLevel,
      hydrationHabits: hydrationHabits ?? this.hydrationHabits,
      scheduleFlexibility: scheduleFlexibility ?? this.scheduleFlexibility,
      createdAt: createdAt ?? this.createdAt,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}

enum SleepQuality { poor, moderate, good }

enum StressLevel { high, moderate, low }

enum ActivityLevel { low, moderate, high }

enum HydrationHabits { poor, moderate, good }

enum ScheduleFlexibility { rigid, moderate, flexible }
