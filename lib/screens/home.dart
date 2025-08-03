import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/theme_provider.dart';
import '../services/gemini_service.dart';
import '../data_storage.dart';
import 'quiz.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _topicController = TextEditingController();
  bool _isGenerating = false;
  List<String> _recentQuizzes = [];
  bool _isLoadingRecent = true;

  final List<String> _suggestedTopics = [
    'Space Exploration',
    'Ancient Civilizations',
    'Modern Art',
    'Computer Science',
    'Environmental Science',
    'Psychology',
    'Economics',
    'Music Theory',
    'Quantum Physics',
    'World War II',
    'Renaissance Art',
    'Human Anatomy',
    'Climate Change',
    'Artificial Intelligence',
    'Classic Literature',
  ];

  @override
  void initState() {
    super.initState();
    _loadRecentQuizzes();
  }

  @override
  void dispose() {
    _topicController.dispose();
    super.dispose();
  }

  Future<void> _loadRecentQuizzes() async {
    try {
      final history = await DataStorage.getQuizHistory();
      setState(() {
        _recentQuizzes = history
            .map((quiz) => quiz.topic)
            .toSet() 
            .take(5)
            .toList();
        _isLoadingRecent = false;
      });
    } catch (e) {
      setState(() {
        _isLoadingRecent = false;
      });
    }
  }

  Future<void> _startQuiz(String topic) async {
    if (topic.trim().isEmpty) return;

    setState(() {
      _isGenerating = true;
    });

    try {
      
      final settings = await DataStorage.getSettings();
      final questionCount = settings['questionsPerQuiz'] ?? 10;
      final difficulty = settings['quizDifficulty'] ?? 'Medium';

      
      final questions = await GeminiService.generateQuiz(
        topic.trim(),
        questionCount: questionCount,
        difficulty: difficulty,
      );

      if (questions.isNotEmpty) {
        
        if (mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => QuizScreen(questions: questions, topic: topic.trim()),
            ),
          );
        }
        
        
        _topicController.clear();
        
        
        await _loadRecentQuizzes();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to generate quiz. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() {
        _isGenerating = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    final isDark = themeProvider.isDarkMode;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: isDark
                      ? [const Color(0xFF3498DB), const Color(0xFF2980B9)]
                      : [const Color(0xFF87CEEB), const Color(0xFF5F9EA0)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome to Quizle!',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'Montserrat',
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Generate AI-powered quizzes on any topic',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.9),
                      fontFamily: 'Montserrat',
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Create a New Quiz',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : const Color(0xFF2C3E50),
                        fontFamily: 'Montserrat',
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _topicController,
                      decoration: InputDecoration(
                        hintText: 'Enter any topic (e.g., "Ancient Rome", "Quantum Physics")',
                        hintStyle: TextStyle(
                          color: isDark ? Colors.white70 : Colors.grey,
                          fontFamily: 'Montserrat',
                        ),
                        prefixIcon: const Icon(Icons.search, color: Color(0xFF3498DB)),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        color: isDark ? Colors.white : const Color(0xFF2C3E50),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _isGenerating ? null : () {
                          if (_topicController.text.trim().isNotEmpty) {
                            _startQuiz(_topicController.text.trim());
                          }
                        },
                        icon: _isGenerating 
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              )
                            : const Icon(Icons.quiz),
                        label: Text(_isGenerating ? 'Generating...' : 'Generate Quiz'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            
            Text(
              'Recent Quizzes',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : const Color(0xFF2C3E50),
                fontFamily: 'Montserrat',
              ),
            ),
            const SizedBox(height: 12),
            if (_isLoadingRecent)
              SizedBox(
                height: 120,
                child: Center(
                  child: CircularProgressIndicator(
                    color: const Color(0xFF3498DB),
                  ),
                ),
              )
            else if (_recentQuizzes.isEmpty)
              SizedBox(
                height: 120,
                child: Center(
                  child: Text(
                    'No recent quizzes yet.\nStart by creating your first quiz!',
                    style: TextStyle(
                      fontSize: 16,
                      color: isDark ? Colors.white70 : Colors.grey,
                      fontFamily: 'Montserrat',
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            else
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _recentQuizzes.length,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 200,
                      margin: const EdgeInsets.only(right: 12),
                      child: Card(
                        elevation: 4,
                        child: InkWell(
                          onTap: () => _startQuiz(_recentQuizzes[index]),
                          borderRadius: BorderRadius.circular(16),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.history,
                                  color: const Color(0xFF3498DB),
                                  size: 24,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  _recentQuizzes[index],
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: isDark ? Colors.white : const Color(0xFF2C3E50),
                                    fontFamily: 'Montserrat',
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const Spacer(),
                                Text(
                                  'Tap to retake',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isDark ? Colors.white70 : Colors.grey,
                                    fontFamily: 'Montserrat',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            
            const SizedBox(height: 24),
            
            
            Text(
              'Suggested Topics',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : const Color(0xFF2C3E50),
                fontFamily: 'Montserrat',
              ),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.5,
              ),
              itemCount: _suggestedTopics.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 4,
                  child: InkWell(
                    onTap: () => _startQuiz(_suggestedTopics[index]),
                    borderRadius: BorderRadius.circular(16),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _getTopicIcon(_suggestedTopics[index]),
                            color: const Color(0xFF3498DB),
                            size: 32,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _suggestedTopics[index],
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white : const Color(0xFF2C3E50),
                              fontFamily: 'Montserrat',
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  IconData _getTopicIcon(String topic) {
    switch (topic.toLowerCase()) {
      case 'space exploration':
        return Icons.rocket_launch;
      case 'ancient civilizations':
        return Icons.history_edu;
      case 'modern art':
        return Icons.palette;
      case 'computer science':
        return Icons.computer;
      case 'environmental science':
        return Icons.eco;
      case 'psychology':
        return Icons.psychology;
      case 'economics':
        return Icons.trending_up;
      case 'music theory':
        return Icons.music_note;
      case 'quantum physics':
        return Icons.science;
      case 'world war ii':
        return Icons.military_tech;
      case 'renaissance art':
        return Icons.brush;
      case 'human anatomy':
        return Icons.favorite;
      case 'climate change':
        return Icons.wb_sunny;
      case 'artificial intelligence':
        return Icons.smart_toy;
      case 'classic literature':
        return Icons.book;
      default:
        return Icons.quiz;
    }
  }
} 