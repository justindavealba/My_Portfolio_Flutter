import 'package:flutter/material.dart';
import 'sections/profile_section.dart';
import 'sections/skills_section.dart';
import 'sections/projects_section.dart';

void main() => runApp(const MyPortfolioApp());

class MyPortfolioApp extends StatefulWidget {
  const MyPortfolioApp({super.key});

  @override
  State<MyPortfolioApp> createState() => _MyPortfolioAppState();
}

class _MyPortfolioAppState extends State<MyPortfolioApp> {
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Single-Page Portfolio',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: Colors.grey[50],
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        useMaterial3: true,
      ),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: PortfolioPage(
        isDarkMode: _isDarkMode,
        onThemeChanged: (value) {
          setState(() {
            _isDarkMode = value;
          });
        },
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PortfolioPage extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const PortfolioPage({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    double contentWidth = screenWidth > 1000 ? 900 : screenWidth * 1;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: contentWidth),
            child: const SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProfileSection(),
                  SizedBox(height: 5),
                  SkillsSection(),
                  SizedBox(height: 20),
                  ProjectsSection(),
                ],
              ),
            ),
          ),
        ),
      ),

      // 🌗 Simple Floating Dark Mode Button
      floatingActionButton: SimpleDarkModeButton(
        isDarkMode: isDarkMode,
        onChanged: onThemeChanged,
      ),
    );
  }
}

/// 🌑 Minimal Circular Button for Dark Mode
class SimpleDarkModeButton extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onChanged;

  const SimpleDarkModeButton({
    super.key,
    required this.isDarkMode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () => onChanged(!isDarkMode),
      backgroundColor: isDarkMode
          ? Colors.tealAccent.shade400
          : Colors.amber.shade400,
      foregroundColor: Colors.white,
      elevation: 6,
      shape: const CircleBorder(),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) =>
            ScaleTransition(scale: animation, child: child),
        child: Icon(
          key: ValueKey(isDarkMode),
          isDarkMode ? Icons.dark_mode : Icons.light_mode,
          size: 28,
        ),
      ),
    );
  }
}
