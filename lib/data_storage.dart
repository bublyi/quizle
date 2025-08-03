

import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'models/user_stats.dart';

class DataStorage {
  static const String _quizHistoryKey = 'quiz_history';
  static const String _userStatsKey = 'user_stats';
  static const String _settingsKey = 'quiz_settings';
  
  static final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  // Quiz History Methods
  static Future<List<QuizResult>> getQuizHistory() async {
    try {
      final String? historyJson = await _secureStorage.read(key: _quizHistoryKey);
      if (historyJson != null) {
        final List<dynamic> historyList = jsonDecode(historyJson);
        return historyList.map((json) => QuizResult.fromJson(json)).toList();
      }
    } catch (e) {
      print('Error loading quiz history: $e');
    }
    return [];
  }

  static Future<void> saveQuizResult(QuizResult result) async {
    try {
      final List<QuizResult> history = await getQuizHistory();
      history.add(result);
      
      // Keep only last 100 results
      if (history.length > 100) {
        history.removeRange(0, history.length - 100);
      }
      
      final String historyJson = jsonEncode(history.map((r) => r.toJson()).toList());
      await _secureStorage.write(key: _quizHistoryKey, value: historyJson);
    } catch (e) {
      print('Error saving quiz result: $e');
    }
  }

  // User Stats Methods
  static Future<UserStats> getUserStats() async {
    try {
      final String? statsJson = await _secureStorage.read(key: _userStatsKey);
      if (statsJson != null) {
        return UserStats.fromJson(jsonDecode(statsJson));
      }
    } catch (e) {
      print('Error loading user stats: $e');
    }
    return UserStats.initial();
  }

  static Future<void> updateUserStats(UserStats stats) async {
    try {
      final String statsJson = jsonEncode(stats.toJson());
      await _secureStorage.write(key: _userStatsKey, value: statsJson);
    } catch (e) {
      print('Error updating user stats: $e');
    }
  }

  // Settings Methods
  static Future<Map<String, dynamic>> getSettings() async {
    try {
      final String? settingsJson = await _secureStorage.read(key: _settingsKey);
      if (settingsJson != null) {
        return jsonDecode(settingsJson);
      }
    } catch (e) {
      print('Error loading settings: $e');
    }
    return {
      'questionsPerQuiz': 10,
      'quizDifficulty': 'Medium',
      'timeLimit': 30,
      'showHints': true,
      'darkMode': false,
    };
  }

  static Future<void> saveSettings(Map<String, dynamic> settings) async {
    try {
      final String settingsJson = jsonEncode(settings);
      await _secureStorage.write(key: _settingsKey, value: settingsJson);
    } catch (e) {
      print('Error saving settings: $e');
    }
  }

  // Clear all data
  static Future<void> clearAllData() async {
    try {
      await _secureStorage.deleteAll();
    } catch (e) {
      print('Error clearing data: $e');
    }
  }
}

class QuizResult {
  final String topic;
  final int score;
  final int totalQuestions;
  final double percentage;
  final DateTime date;
  final Duration timeTaken;
  final String difficulty;

  QuizResult({
    required this.topic,
    required this.score,
    required this.totalQuestions,
    required this.percentage,
    required this.date,
    required this.timeTaken,
    required this.difficulty,
  });

  Map<String, dynamic> toJson() {
    return {
      'topic': topic,
      'score': score,
      'totalQuestions': totalQuestions,
      'percentage': percentage,
      'date': date.toIso8601String(),
      'timeTaken': timeTaken.inSeconds,
      'difficulty': difficulty,
    };
  }

  factory QuizResult.fromJson(Map<String, dynamic> json) {
    return QuizResult(
      topic: json['topic'] ?? '',
      score: json['score'] ?? 0,
      totalQuestions: json['totalQuestions'] ?? 0,
      percentage: (json['percentage'] ?? 0.0).toDouble(),
      date: DateTime.parse(json['date'] ?? DateTime.now().toIso8601String()),
      timeTaken: Duration(seconds: json['timeTaken'] ?? 0),
      difficulty: json['difficulty'] ?? 'Medium',
    );
  }
}
