import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'screens/home.dart';
import 'screens/quiz.dart';
import 'screens/stats.dart';
import 'screens/explore.dart';
import 'screens/settings.dart';
import 'services/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const QuizleApp());
}

class QuizleApp extends StatelessWidget {
  const QuizleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'Quizle - AI Quiz Generator',
            debugShowCheckedModeBanner: false,
            theme: themeProvider.currentTheme,
            home: const QuizleHome(),
          );
        },
      ),
    );
  }
}

class QuizleHome extends StatefulWidget {
  const QuizleHome({super.key});

  @override
  State<QuizleHome> createState() => _QuizleHomeState();
}

class _QuizleHomeState extends State<QuizleHome> {
  int _selectedIndex = 0;
  bool _isDrawerOpen = false;

  final List<Widget> _pages = [
    const HomeScreen(),
    const QuizScreen(),
    const StatsScreen(),
    const ExploreScreen(),
    const SettingsScreen(),
  ];

  final List<String> _pageTitles = [
    'Home',
    'Quiz',
    'Stats',
    'Explore',
    'Settings',
  ];

  void _onNavBarTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _toggleDrawer() {
    setState(() {
      _isDrawerOpen = !_isDrawerOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF1A1A1A) : const Color(0xFFF0F8FF),
      body: Stack(
        children: [
          
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [
                        const Color(0xFF1A1A1A),
                        const Color(0xFF2C3E50),
                        const Color(0xFF3498DB),
                      ]
                    : [
                        const Color(0xFFF0F8FF),
                        const Color(0xFFE3F2FD),
                        const Color(0xFFBBDEFB),
                      ],
              ),
            ),
          ),
          
          
          Column(
            children: [
              
              Container(
                padding: const EdgeInsets.only(top: 50, left: 16, right: 16, bottom: 16),
                child: Row(
                  children: [
                    
                    GestureDetector(
                      onTap: _toggleDrawer,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isDark ? Colors.white.withOpacity(0.1) : Colors.white.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          _isDrawerOpen ? Icons.close : Icons.menu,
                          color: isDark ? Colors.white : const Color(0xFF2C3E50),
                          size: 24,
                        ),
                      ),
                    ),
                    
                    const SizedBox(width: 16),
                    
                    
                    Expanded(
                      child: Text(
                        'Quizle',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : const Color(0xFF2C3E50),
                          fontFamily: 'Montserrat',
                        ),
                      ),
                    ),
                    
                    
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white.withOpacity(0.1) : Colors.white.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.person,
                        color: isDark ? Colors.white : const Color(0xFF2C3E50),
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
              
              
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (Widget child, Animation<double> animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0.1, 0),
                          end: Offset.zero,
                        ).animate(CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeInOut,
                        )),
                        child: child,
                      ),
                    );
                  },
                  child: _pages[_selectedIndex],
                ),
              ),
            ],
          ),
          
          
          if (_isDrawerOpen)
            GestureDetector(
              onTap: _toggleDrawer,
              child: Container(
                color: Colors.black.withOpacity(0.5),
                child: const SizedBox.expand(),
              ),
            ),
          
          
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            left: _isDrawerOpen ? 0 : -300,
            top: 0,
            bottom: 0,
            width: 300,
            child: Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF2C3E50) : Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(2, 0),
                  ),
                ],
              ),
              child: Column(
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
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 40),
                        Text(
                          'Quizle',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontFamily: 'Montserrat',
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'AI Quiz Generator',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white.withOpacity(0.8),
                            fontFamily: 'Montserrat',
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.zero,
                      children: [
                        _buildDrawerItem(0, Icons.home, 'Home'),
                        _buildDrawerItem(1, Icons.quiz, 'Quiz'),
                        _buildDrawerItem(2, Icons.bar_chart, 'Stats'),
                        _buildDrawerItem(3, Icons.explore, 'Explore'),
                        _buildDrawerItem(4, Icons.settings, 'Settings'),
                      ],
                    ),
                  ),
                  
                  
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Icon(
                          isDark ? Icons.dark_mode : Icons.light_mode,
                          color: isDark ? Colors.white70 : const Color(0xFF2C3E50),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Dark Mode',
                          style: TextStyle(
                            fontSize: 16,
                            color: isDark ? Colors.white70 : const Color(0xFF2C3E50),
                            fontFamily: 'Montserrat',
                          ),
                        ),
                        const Spacer(),
                        Switch(
                          value: isDark,
                          onChanged: (value) {
                            themeProvider.toggleTheme();
                          },
                          activeColor: const Color(0xFF3498DB),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF2C3E50) : Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          selectedItemColor: const Color(0xFF3498DB),
          unselectedItemColor: isDark ? Colors.white70 : Colors.grey,
          selectedLabelStyle: const TextStyle(fontFamily: 'Montserrat', fontWeight: FontWeight.w600),
          unselectedLabelStyle: const TextStyle(fontFamily: 'Montserrat'),
          currentIndex: _selectedIndex,
          onTap: _onNavBarTap,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.quiz),
              label: 'Quiz',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart),
              label: 'Stats',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.explore),
              label: 'Explore',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(int index, IconData icon, String title) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    final isDark = themeProvider.isDarkMode;
    final isSelected = _selectedIndex == index;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isSelected
            ? const Color(0xFF3498DB).withOpacity(0.2)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected
              ? const Color(0xFF3498DB)
              : (isDark ? Colors.white70 : const Color(0xFF2C3E50)),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected
                ? const Color(0xFF3498DB)
                : (isDark ? Colors.white70 : const Color(0xFF2C3E50)),
            fontFamily: 'Montserrat',
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        onTap: () {
          _onNavBarTap(index);
          _toggleDrawer();
        },
      ),
    );
  }
}
