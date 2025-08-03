class UserStats {
  final int totalQuizzes;
  final int totalQuestions;
  final int totalScore;
  final Duration totalStudyTime;
  final Map<String, int> topicCounts;
  final List<String> achievements;
  final DateTime lastActive;
  final int streakDays;
  final double averageScore;

  UserStats({
    required this.totalQuizzes,
    required this.totalQuestions,
    required this.totalScore,
    required this.totalStudyTime,
    required this.topicCounts,
    required this.achievements,
    required this.lastActive,
    required this.streakDays,
    required this.averageScore,
  });

  factory UserStats.initial() {
    return UserStats(
      totalQuizzes: 0,
      totalQuestions: 0,
      totalScore: 0,
      totalStudyTime: Duration.zero,
      topicCounts: {},
      achievements: [],
      lastActive: DateTime.now(),
      streakDays: 0,
      averageScore: 0.0,
    );
  }

  factory UserStats.fromJson(Map<String, dynamic> json) {
    return UserStats(
      totalQuizzes: json['totalQuizzes'] ?? 0,
      totalQuestions: json['totalQuestions'] ?? 0,
      totalScore: json['totalScore'] ?? 0,
      totalStudyTime: Duration(seconds: json['totalStudyTime'] ?? 0),
      topicCounts: Map<String, int>.from(json['topicCounts'] ?? {}),
      achievements: List<String>.from(json['achievements'] ?? []),
      lastActive: DateTime.parse(
          json['lastActive'] ?? DateTime.now().toIso8601String()),
      streakDays: json['streakDays'] ?? 0,
      averageScore: (json['averageScore'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalQuizzes': totalQuizzes,
      'totalQuestions': totalQuestions,
      'totalScore': totalScore,
      'totalStudyTime': totalStudyTime.inSeconds,
      'topicCounts': topicCounts,
      'achievements': achievements,
      'lastActive': lastActive.toIso8601String(),
      'streakDays': streakDays,
      'averageScore': averageScore,
    };
  }

  UserStats copyWith({
    int? totalQuizzes,
    int? totalQuestions,
    int? totalScore,
    Duration? totalStudyTime,
    Map<String, int>? topicCounts,
    List<String>? achievements,
    DateTime? lastActive,
    int? streakDays,
    double? averageScore,
  }) {
    return UserStats(
      totalQuizzes: totalQuizzes ?? this.totalQuizzes,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      totalScore: totalScore ?? this.totalScore,
      totalStudyTime: totalStudyTime ?? this.totalStudyTime,
      topicCounts: topicCounts ?? this.topicCounts,
      achievements: achievements ?? this.achievements,
      lastActive: lastActive ?? this.lastActive,
      streakDays: streakDays ?? this.streakDays,
      averageScore: averageScore ?? this.averageScore,
    );
  }

  String get performanceLevel {
    if (averageScore >= 90) return 'Quiz Master';
    if (averageScore >= 80) return 'Knowledge Expert';
    if (averageScore >= 70) return 'Learning Enthusiast';
    if (averageScore >= 60) return 'Knowledge Seeker';
    return 'Getting Started';
  }
}
