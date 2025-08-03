import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/theme_provider.dart';
import '../services/gemini_service.dart';
import '../data_storage.dart';
import 'quiz.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final List<QuizCategory> _categories = [
    QuizCategory(
      name: 'Science',
      icon: Icons.science,
      color: Colors.blue,
      topics: ['Physics', 'Chemistry', 'Biology', 'Astronomy', 'Geology'],
    ),
    QuizCategory(
      name: 'History',
      icon: Icons.history_edu,
      color: Colors.orange,
      topics: ['Ancient Civilizations', 'World Wars', 'Renaissance', 'Industrial Revolution'],
    ),
    QuizCategory(
      name: 'Literature',
      icon: Icons.book,
      color: Colors.purple,
      topics: ['Classic Novels', 'Poetry', 'Shakespeare', 'Modern Literature'],
    ),
    QuizCategory(
      name: 'Mathematics',
      icon: Icons.functions,
      color: Colors.green,
      topics: ['Algebra', 'Geometry', 'Calculus', 'Statistics'],
    ),
    QuizCategory(
      name: 'Arts',
      icon: Icons.palette,
      color: Colors.pink,
      topics: ['Painting', 'Sculpture', 'Music', 'Architecture'],
    ),
    QuizCategory(
      name: 'Technology',
      icon: Icons.computer,
      color: Colors.indigo,
      topics: ['Programming', 'AI', 'Cybersecurity', 'Web Development'],
    ),
  ];

  final List<String> _dailyChallenges = [
    'Complete 3 quizzes today',
    'Score 90% or higher',
    'Try a new topic',
    'Study for 30 minutes',
  ];

  bool _isGenerating = false;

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
            
            Text(
              'Explore Topics',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : const Color(0xFF2C3E50),
                fontFamily: 'Montserrat',
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Discover new subjects and challenge yourself',
              style: TextStyle(
                fontSize: 16,
                color: isDark ? Colors.white70 : Colors.grey,
                fontFamily: 'Montserrat',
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
                    Row(
                      children: [
                        Icon(
                          Icons.local_fire_department,
                          color: Colors.orange,
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Daily Challenges',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: isDark ? Colors.white : const Color(0xFF2C3E50),
                            fontFamily: 'Montserrat',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ..._dailyChallenges.map((challenge) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Colors.orange,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              challenge,
                              style: TextStyle(
                                fontSize: 14,
                                color: isDark ? Colors.white70 : const Color(0xFF2C3E50),
                                fontFamily: 'Montserrat',
                              ),
                            ),
                          ),
                          Icon(
                            Icons.check_circle_outline,
                            color: Colors.grey,
                            size: 20,
                          ),
                        ],
                      ),
                    )),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            
            Card(
              elevation: 4,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isDark
                        ? [const Color(0xFF3498DB), const Color(0xFF2980B9)]
                        : [const Color(0xFF87CEEB), const Color(0xFF5F9EA0)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.shuffle,
                          color: Colors.white,
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Random Quiz',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            fontFamily: 'Montserrat',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Feeling adventurous? Try a random topic!',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.9),
                        fontFamily: 'Montserrat',
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _isGenerating ? null : _startRandomQuiz,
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
                        label: Text(_isGenerating ? 'Generating...' : 'Start Random Quiz'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF3498DB),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            
            Text(
              'Browse Categories',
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
                childAspectRatio: 1.2,
              ),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                return Card(
                  elevation: 4,
                  child: InkWell(
                    onTap: () => _showCategoryTopics(category),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            category.color.withOpacity(0.1),
                            category.color.withOpacity(0.05),
                          ],
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            category.icon,
                            color: category.color,
                            size: 48,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            category.name,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white : const Color(0xFF2C3E50),
                              fontFamily: 'Montserrat',
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${category.topics.length} topics',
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
                );
              },
            ),
            
            const SizedBox(height: 24),
            
            
            Text(
              'Trending Topics',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : const Color(0xFF2C3E50),
                fontFamily: 'Montserrat',
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 10,
                itemBuilder: (context, index) {
                  final trendingTopics = [
                    'Artificial Intelligence',
                    'Climate Change',
                    'Space Exploration',
                    'Ancient Egypt',
                    'Quantum Physics',
                    'Renaissance Art',
                    'Machine Learning',
                    'World War II',
                    'Human Anatomy',
                    'Modern Literature',
                  ];
                  
                  return Container(
                    width: 200,
                    margin: const EdgeInsets.only(right: 12),
                    child: Card(
                      elevation: 4,
                      child: InkWell(
                        onTap: () => _startQuiz(trendingTopics[index]),
                        borderRadius: BorderRadius.circular(16),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.trending_up,
                                    color: const Color(0xFF3498DB),
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Trending',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: const Color(0xFF3498DB),
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'Montserrat',
                                    ),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Text(
                                trendingTopics[index],
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: isDark ? Colors.white : const Color(0xFF2C3E50),
                                  fontFamily: 'Montserrat',
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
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
          ],
        ),
      ),
    );
  }

  Future<void> _startRandomQuiz() async {
    setState(() {
      _isGenerating = true;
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
      
      final randomTopic = topics[DateTime.now().millisecond % topics.length];
      
      
      final questions = await GeminiService.generateQuiz(
        randomTopic,
        questionCount: questionCount,
        difficulty: difficulty,
      );

      if (questions.isNotEmpty && mounted) {
        
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => QuizScreen(questions: questions, topic: randomTopic),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to generate random quiz. Please try again.'),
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

  Future<void> _startQuiz(String topic) async {
    setState(() {
      _isGenerating = true;
    });

    try {
      
      final settings = await DataStorage.getSettings();
      final questionCount = settings['questionsPerQuiz'] ?? 10;
      final difficulty = settings['quizDifficulty'] ?? 'Medium';

      
      final questions = await GeminiService.generateQuiz(
        topic,
        questionCount: questionCount,
        difficulty: difficulty,
      );

      if (questions.isNotEmpty && mounted) {
        
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => QuizScreen(questions: questions, topic: topic),
          ),
        );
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

  void _showCategoryTopics(QuizCategory category) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildCategoryModal(category),
    );
  }

  Widget _buildCategoryModal(QuizCategory category) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    final isDark = themeProvider.isDarkMode;

    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2C3E50) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(
                  category.icon,
                  color: category.color,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Text(
                  category.name,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : const Color(0xFF2C3E50),
                    fontFamily: 'Montserrat',
                  ),
                ),
              ],
            ),
          ),
          
          
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: category.topics.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: category.color.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.quiz,
                      color: category.color,
                      size: 20,
                    ),
                  ),
                  title: Text(
                    category.topics[index],
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : const Color(0xFF2C3E50),
                      fontFamily: 'Montserrat',
                    ),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.pop(context);
                    _startQuiz(category.topics[index]);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class QuizCategory {
  final String name;
  final IconData icon;
  final Color color;
  final List<String> topics;

  QuizCategory({
    required this.name,
    required this.icon,
    required this.color,
    required this.topics,
  });
} 