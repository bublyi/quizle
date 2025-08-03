import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/theme_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _soundEnabled = true;
  bool _hapticEnabled = true;
  String _quizDifficulty = 'Medium';
  int _questionsPerQuiz = 10;
  int _timeLimit = 0; 

  final List<String> _difficultyLevels = ['Easy', 'Medium', 'Hard'];
  final List<int> _questionCounts = [5, 10, 15, 20];
  final List<int> _timeLimits = [0, 5, 10, 15, 20]; 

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
              'Settings',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : const Color(0xFF2C3E50),
                fontFamily: 'Montserrat',
              ),
            ),
            const SizedBox(height: 24),
            
            
            _buildSectionHeader('Appearance', Icons.palette),
            const SizedBox(height: 12),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildSettingTile(
                      title: 'Dark Mode',
                      subtitle: 'Switch between light and dark themes',
                      icon: Icons.dark_mode,
                      trailing: Switch(
                        value: isDark,
                        onChanged: (value) {
                          themeProvider.toggleTheme();
                        },
                        activeColor: const Color(0xFF3498DB),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            
            _buildSectionHeader('Quiz Settings', Icons.quiz),
            const SizedBox(height: 12),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildSettingTile(
                      title: 'Difficulty Level',
                      subtitle: 'Choose quiz difficulty',
                      icon: Icons.trending_up,
                      trailing: DropdownButton<String>(
                        value: _quizDifficulty,
                        onChanged: (value) {
                          setState(() {
                            _quizDifficulty = value!;
                          });
                        },
                        items: _difficultyLevels.map((difficulty) {
                          return DropdownMenuItem(
                            value: difficulty,
                            child: Text(
                              difficulty,
                              style: const TextStyle(fontFamily: 'Montserrat'),
                            ),
                          );
                        }).toList(),
                        underline: Container(),
                      ),
                    ),
                    const Divider(),
                    _buildSettingTile(
                      title: 'Questions per Quiz',
                      subtitle: 'Number of questions in each quiz',
                      icon: Icons.question_answer,
                      trailing: DropdownButton<int>(
                        value: _questionsPerQuiz,
                        onChanged: (value) {
                          setState(() {
                            _questionsPerQuiz = value!;
                          });
                        },
                        items: _questionCounts.map((count) {
                          return DropdownMenuItem(
                            value: count,
                            child: Text(
                              count.toString(),
                              style: const TextStyle(fontFamily: 'Montserrat'),
                            ),
                          );
                        }).toList(),
                        underline: Container(),
                      ),
                    ),
                    const Divider(),
                    _buildSettingTile(
                      title: 'Time Limit',
                      subtitle: _timeLimit == 0 ? 'No time limit' : '$_timeLimit minutes per question',
                      icon: Icons.timer,
                      trailing: DropdownButton<int>(
                        value: _timeLimit,
                        onChanged: (value) {
                          setState(() {
                            _timeLimit = value!;
                          });
                        },
                        items: _timeLimits.map((limit) {
                          return DropdownMenuItem(
                            value: limit,
                            child: Text(
                              limit == 0 ? 'No limit' : '${limit}m',
                              style: const TextStyle(fontFamily: 'Montserrat'),
                            ),
                          );
                        }).toList(),
                        underline: Container(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            
            _buildSectionHeader('Notifications', Icons.notifications),
            const SizedBox(height: 12),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildSettingTile(
                      title: 'Push Notifications',
                      subtitle: 'Receive daily quiz reminders',
                      icon: Icons.notifications_active,
                      trailing: Switch(
                        value: _notificationsEnabled,
                        onChanged: (value) {
                          setState(() {
                            _notificationsEnabled = value;
                          });
                        },
                        activeColor: const Color(0xFF3498DB),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            
            _buildSectionHeader('Sound & Haptics', Icons.volume_up),
            const SizedBox(height: 12),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildSettingTile(
                      title: 'Sound Effects',
                      subtitle: 'Play sounds during quizzes',
                      icon: Icons.volume_up,
                      trailing: Switch(
                        value: _soundEnabled,
                        onChanged: (value) {
                          setState(() {
                            _soundEnabled = value;
                          });
                        },
                        activeColor: const Color(0xFF3498DB),
                      ),
                    ),
                    const Divider(),
                    _buildSettingTile(
                      title: 'Haptic Feedback',
                      subtitle: 'Vibrate on interactions',
                      icon: Icons.vibration,
                      trailing: Switch(
                        value: _hapticEnabled,
                        onChanged: (value) {
                          setState(() {
                            _hapticEnabled = value;
                          });
                        },
                        activeColor: const Color(0xFF3498DB),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            
            _buildSectionHeader('About', Icons.info),
            const SizedBox(height: 12),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildSettingTile(
                      title: 'App Version',
                      subtitle: '1.0.0',
                      icon: Icons.info_outline,
                      onTap: () {},
                    ),
                    const Divider(),
                    _buildSettingTile(
                      title: 'Privacy Policy',
                      subtitle: 'Read our privacy policy',
                      icon: Icons.privacy_tip,
                      onTap: () {
                        _showPrivacyPolicy();
                      },
                    ),
                    const Divider(),
                    _buildSettingTile(
                      title: 'Terms of Service',
                      subtitle: 'Read our terms of service',
                      icon: Icons.description,
                      onTap: () {
                        _showTermsOfService();
                      },
                    ),
                    const Divider(),
                    _buildSettingTile(
                      title: 'Rate App',
                      subtitle: 'Rate us on the app store',
                      icon: Icons.star,
                      onTap: () {
                        _rateApp();
                      },
                    ),
                    const Divider(),
                    _buildSettingTile(
                      title: 'Share App',
                      subtitle: 'Share with friends',
                      icon: Icons.share,
                      onTap: () {
                        _shareApp();
                      },
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            
            _buildSectionHeader('Data', Icons.storage),
            const SizedBox(height: 12),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildSettingTile(
                      title: 'Clear Quiz History',
                      subtitle: 'Delete all quiz results',
                      icon: Icons.delete_forever,
                      onTap: () {
                        _showClearHistoryDialog();
                      },
                    ),
                    const Divider(),
                    _buildSettingTile(
                      title: 'Reset Settings',
                      subtitle: 'Restore default settings',
                      icon: Icons.restore,
                      onTap: () {
                        _showResetSettingsDialog();
                      },
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    final isDark = themeProvider.isDarkMode;

    return Row(
      children: [
        Icon(
          icon,
          color: const Color(0xFF3498DB),
          size: 20,
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : const Color(0xFF2C3E50),
            fontFamily: 'Montserrat',
          ),
        ),
      ],
    );
  }

  Widget _buildSettingTile({
    required String title,
    required String subtitle,
    required IconData icon,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    final isDark = themeProvider.isDarkMode;

    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0xFF3498DB).withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: const Color(0xFF3498DB),
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: isDark ? Colors.white : const Color(0xFF2C3E50),
          fontFamily: 'Montserrat',
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 14,
          color: isDark ? Colors.white70 : Colors.grey,
          fontFamily: 'Montserrat',
        ),
      ),
      trailing: trailing,
      onTap: onTap,
    );
  }

  void _showPrivacyPolicy() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Privacy Policy'),
        content: const Text(
          'This app collects minimal data to provide quiz functionality. Your quiz results are stored locally on your device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showTermsOfService() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Terms of Service'),
        content: const Text(
          'By using this app, you agree to use it responsibly and not misuse the AI-generated content.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _rateApp() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Thank you for your feedback!'),
        backgroundColor: Color(0xFF3498DB),
      ),
    );
  }

  void _shareApp() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Sharing app...'),
        backgroundColor: Color(0xFF3498DB),
      ),
    );
  }

  void _showClearHistoryDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Quiz History'),
        content: const Text(
          'Are you sure you want to delete all your quiz results? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Quiz history cleared'),
                  backgroundColor: Color(0xFF3498DB),
                ),
              );
            },
            child: const Text('Clear', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showResetSettingsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Settings'),
        content: const Text(
          'Are you sure you want to reset all settings to their default values?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _notificationsEnabled = true;
                _soundEnabled = true;
                _hapticEnabled = true;
                _quizDifficulty = 'Medium';
                _questionsPerQuiz = 10;
                _timeLimit = 0;
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Settings reset to default'),
                  backgroundColor: Color(0xFF3498DB),
                ),
              );
            },
            child: const Text('Reset', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
} 