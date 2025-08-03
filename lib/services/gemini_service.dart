import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  static const String _apiKey = '[GEMINI_API_KEY]';
  static const String _modelName = 'gemini-2.0-flash';

  static Future<List<QuizQuestion>> generateQuiz(String topic, {
    int questionCount = 10,
    String difficulty = 'Medium',
  }) async {
    try {
      final model = GenerativeModel(
        model: _modelName,
        apiKey: _apiKey,
      );

      final prompt = '''
Generate a $difficulty level quiz about "$topic" with exactly $questionCount multiple choice questions.
Each question should have exactly 4 options (A, B, C, D) with only one correct answer.
Provide a brief but informative explanation for each correct answer.

Requirements:
- Questions should be educational and accurate
- Options should be plausible but only one correct
- Explanations should be clear and helpful
- Vary the difficulty based on the specified level

Format the response as valid JSON:
{
  "questions": [
    {
      "question": "Question text here?",
      "options": ["Option A", "Option B", "Option C", "Option D"],
      "correctAnswer": 0,
      "explanation": "Clear explanation for why this is correct"
    }
  ]
}

Only return the JSON response, no additional text.
''';

      final content = [Content.text(prompt)];
      final response = await model.generateContent(content);
      final responseText = response.text;
      
      if (responseText == null) {
        throw Exception('No response from Gemini API');
      }

      
      final jsonString = _extractJsonFromResponse(responseText);
      final jsonData = json.decode(jsonString);
      final questions = jsonData['questions'] as List;
      
      return questions.map((q) => QuizQuestion(
        question: q['question'],
        options: List<String>.from(q['options']),
        correctAnswer: q['correctAnswer'],
        explanation: q['explanation'],
      )).toList();
    } catch (e) {
      print('Error generating quiz: $e');
      
      return _generateFallbackQuiz(topic, questionCount, difficulty);
    }
  }

  static String _extractJsonFromResponse(String responseText) {
    
    int startIndex = responseText.indexOf('{');
    int endIndex = responseText.lastIndexOf('}');
    
    if (startIndex != -1 && endIndex != -1 && endIndex > startIndex) {
      return responseText.substring(startIndex, endIndex + 1);
    }
    
    
    throw Exception('Invalid response format from API');
  }

  static List<QuizQuestion> _generateFallbackQuiz(String topic, int questionCount, String difficulty) {
    return List.generate(questionCount, (index) {
      return QuizQuestion(
        question: "What is a key aspect of $topic?",
        options: [
          "Option A",
          "Option B", 
          "Option C",
          "Option D",
        ],
        correctAnswer: index % 4,
        explanation: "This is a fallback question about $topic. Please try again later for AI-generated questions.",
      );
    });
  }
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctAnswer;
  final String explanation;

  QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
  });
}
