import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/theme_provider.dart';
import '../services/gemini_service.dart';
import '../data_storage.dart';

class QuizScreen extends StatefulWidget {
  final List<QuizQuestion>? questions;
  final String? topic;

  const QuizScreen({
    super.key,
    this.questions,
    this.topic,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _isLoading = false;
  int? _selectedAnswer;
  bool _showResult = false;
  bool _quizCompleted = false;
  List<QuizQuestion> _questions = [];
  String _currentTopic = '';
  DateTime _startTime = DateTime.now();

  @override
  void initState() {
    super.initState();
    if (widget.questions != null && widget.topic != null) {
      
      _questions = widget.questions!;
      _currentTopic = widget.topic!;
      _startTime = DateTime.now();
    } else {
      
      _loadQuiz();
    }
  }

  Future<void> _loadQuiz() async {
    setState(() {
      _isLoading = true;
    });

    try {
      
      final settings = await DataStorage.getSettings();
      final questionCount = settings['questionsPerQuiz'] ?? 10;
      final difficulty = settings['quizDifficulty'] ?? 'Medium';

      
      final topics = [
        'World History', 'Science', 'Literature', 'Mathematics', 
        'Geography', 'Art', 'Music', 'Technology', 'Biology', 
        'Chemistry', 'Physics', 'Computer Science', 'Economics',
        'Psychology', 'Philosophy', 'Astronomy', 'Medicine'
      ];
      
      _currentTopic = topics[DateTime.now().millisecond % topics.length];
      
      
      _questions = await GeminiService.generateQuiz(
        _currentTopic,
        questionCount: questionCount,
        difficulty: difficulty,
      );

      setState(() {
        _isLoading = false;
        _startTime = DateTime.now();
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error loading quiz: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    final isDark = themeProvider.isDarkMode;

    if (_isLoading) {
      return SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                color: const Color(0xFF3498DB),
              ),
              const SizedBox(height: 24),
              Text(
                'Generating your quiz...',
                style: TextStyle(
                  fontSize: 18,
                  color: isDark ? Colors.white70 : Colors.grey,
                  fontFamily: 'Montserrat',
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Topic: $_currentTopic',
                style: TextStyle(
                  fontSize: 14,
                  color: isDark ? Colors.white.withOpacity(0.5) : Colors.grey,
                  fontFamily: 'Montserrat',
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_questions.isEmpty) {
      return SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.grey,
              ),
              const SizedBox(height: 16),
              Text(
                'No quiz available',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : const Color(0xFF2C3E50),
                  fontFamily: 'Montserrat',
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Try again later',
                style: TextStyle(
                  fontSize: 16,
                  color: isDark ? Colors.white70 : Colors.grey,
                  fontFamily: 'Montserrat',
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _loadQuiz,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (_quizCompleted) {
      return _buildQuizResult();
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Question ${_currentQuestionIndex + 1} of ${_questions.length}',
                        style: TextStyle(
                          fontSize: 16,
                          color: isDark ? Colors.white70 : Colors.grey,
                          fontFamily: 'Montserrat',
                        ),
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: (_currentQuestionIndex + 1) / _questions.length,
                        backgroundColor: isDark ? Colors.grey[800] : Colors.grey[300],
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF3498DB)),
                        minHeight: 8,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF3498DB),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Score: $_score',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Montserrat',
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            
            Expanded(
              child: Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _questions[_currentQuestionIndex].question,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.white : const Color(0xFF2C3E50),
                          fontFamily: 'Montserrat',
                        ),
                      ),
                      
                      const SizedBox(height: 32),
                      
                      
                      Expanded(
                        child: ListView.builder(
                          itemCount: _questions[_currentQuestionIndex].options.length,
                          itemBuilder: (context, index) {
                            final option = _questions[_currentQuestionIndex].options[index];
                            final isSelected = _selectedAnswer == index;
                            final isCorrect = _showResult && index == _questions[_currentQuestionIndex].correctAnswer;
                            final isWrong = _showResult && isSelected && !isCorrect;
                            
                            Color backgroundColor;
                            Color textColor;
                            
                            if (_showResult) {
                              if (isCorrect) {
                                backgroundColor = Colors.green.withOpacity(0.2);
                                textColor = Colors.green;
                              } else if (isWrong) {
                                backgroundColor = Colors.red.withOpacity(0.2);
                                textColor = Colors.red;
                              } else {
                                backgroundColor = isDark ? Colors.grey[800]! : Colors.grey[100]!;
                                textColor = isDark ? Colors.white70 : Colors.grey;
                              }
                            } else {
                              backgroundColor = isSelected 
                                  ? const Color(0xFF3498DB).withOpacity(0.2)
                                  : (isDark ? Colors.grey[800]! : Colors.grey[100]!);
                              textColor = isSelected 
                                  ? const Color(0xFF3498DB)
                                  : (isDark ? Colors.white : const Color(0xFF2C3E50));
                            }
                            
                            return Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              child: InkWell(
                                onTap: _showResult ? null : () {
                                  setState(() {
                                    _selectedAnswer = index;
                                  });
                                },
                                borderRadius: BorderRadius.circular(12),
                                child: Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: backgroundColor,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: isSelected ? const Color(0xFF3498DB) : Colors.transparent,
                                      width: 2,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 24,
                                        height: 24,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: isSelected ? const Color(0xFF3498DB) : Colors.transparent,
                                          border: Border.all(
                                            color: isSelected ? const Color(0xFF3498DB) : Colors.grey,
                                          ),
                                        ),
                                        child: isSelected
                                            ? const Icon(Icons.check, color: Colors.white, size: 16)
                                            : null,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          option,
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: textColor,
                                            fontFamily: 'Montserrat',
                                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                          ),
                                        ),
                                      ),
                                      if (_showResult && isCorrect)
                                        const Icon(Icons.check_circle, color: Colors.green, size: 24),
                                      if (_showResult && isWrong)
                                        const Icon(Icons.cancel, color: Colors.red, size: 24),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      
                      
                      if (_showResult) ...[
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFF3498DB).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(0xFF3498DB).withOpacity(0.3),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.lightbulb, color: Color(0xFF3498DB)),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Explanation',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF3498DB),
                                      fontFamily: 'Montserrat',
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _questions[_currentQuestionIndex].explanation,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: isDark ? Colors.white70 : const Color(0xFF2C3E50),
                                  fontFamily: 'Montserrat',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            
            Row(
              children: [
                if (!_showResult) ...[
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _selectedAnswer == null ? null : _submitAnswer,
                      child: const Text('Submit Answer'),
                    ),
                  ),
                ] else ...[
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _nextQuestion,
                      child: Text(_currentQuestionIndex == _questions.length - 1 ? 'Finish Quiz' : 'Next Question'),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _submitAnswer() {
    if (_selectedAnswer == null) return;
    
    setState(() {
      _showResult = true;
      if (_selectedAnswer == _questions[_currentQuestionIndex].correctAnswer) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _selectedAnswer = null;
        _showResult = false;
      });
    } else {
      _completeQuiz();
    }
  }

  Future<void> _completeQuiz() async {
    final timeTaken = DateTime.now().difference(_startTime);
    
    
    final result = QuizResult(
      topic: _currentTopic,
      score: _score,
      totalQuestions: _questions.length,
      percentage: (_score / _questions.length) * 100,
      date: DateTime.now(),
      timeTaken: timeTaken,
      difficulty: 'Medium',
    );
    
    await DataStorage.saveQuizResult(result);
    
    setState(() {
      _quizCompleted = true;
    });
  }

  Widget _buildQuizResult() {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    final isDark = themeProvider.isDarkMode;
    final percentage = (_score / _questions.length) * 100;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  children: [
                    Icon(
                      percentage >= 80 ? Icons.emoji_events : 
                      percentage >= 60 ? Icons.thumb_up : Icons.school,
                      size: 64,
                      color: percentage >= 80 ? Colors.amber : 
                             percentage >= 60 ? Colors.green : const Color(0xFF3498DB),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      percentage >= 80 ? 'Excellent!' :
                      percentage >= 60 ? 'Good Job!' : 'Keep Learning!',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : const Color(0xFF2C3E50),
                        fontFamily: 'Montserrat',
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'You scored $_score out of ${_questions.length}',
                      style: TextStyle(
                        fontSize: 18,
                        color: isDark ? Colors.white70 : Colors.grey,
                        fontFamily: 'Montserrat',
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${percentage.toStringAsFixed(1)}%',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF3498DB),
                        fontFamily: 'Montserrat',
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Topic: $_currentTopic',
                      style: TextStyle(
                        fontSize: 16,
                        color: isDark ? Colors.white70 : Colors.grey,
                        fontFamily: 'Montserrat',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 32),
            
            
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _retakeQuiz,
                    icon: const Icon(Icons.refresh),
                    label: const Text('New Quiz'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: Color(0xFF3498DB)),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _goHome,
                    icon: const Icon(Icons.home),
                    label: const Text('Go Home'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _retakeQuiz() {
    setState(() {
      _currentQuestionIndex = 0;
      _score = 0;
      _selectedAnswer = null;
      _showResult = false;
      _quizCompleted = false;
      _questions = [];
    });
    _loadQuiz();
  }

  void _goHome() {
    
    
    Navigator.pop(context);
  }
} 