import 'package:flutter/material.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // 🔹 Title (with underline design)
          Column(
            children: [
              Text(
                "Skills & Technologies",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                  color: isDark ? Colors.orange.shade200 : Colors.black87,
                  shadows: [
                    Shadow(
                      color: isDark
                          ? Colors.orange.withOpacity(0.3)
                          : Colors.black.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Container(
                height: 4,
                width: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: LinearGradient(
                    colors: isDark
                        ? [Colors.orange, Colors.yellow]
                        : [Colors.blue, Colors.purple],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),

          // 🔹 Skill Categories
          _buildSkillCategory(context, 'Frontend & Design', [
            ['HTML5', Icons.code, Colors.redAccent],
            ['CSS3', Icons.style, Colors.blue],
            ['JavaScript', Icons.javascript, Colors.amber],
            ['Bootstrap', Icons.web, Colors.purple],
            ['Canva', Icons.design_services, Colors.pink],
          ]),
          const SizedBox(height: 30),

          _buildSkillCategory(context, 'Backend & Databases', [
            ['Node.js', Icons.settings, Colors.green],
            ['MySQL', Icons.storage, Colors.orange],
          ]),
          const SizedBox(height: 30),

          _buildSkillCategory(context, 'Programming Languages', [
            ['C++', Icons.memory, Colors.blueGrey],
            ['Java', Icons.coffee, Colors.redAccent],
            ['Python', Icons.timeline, Colors.teal],
          ]),
          const SizedBox(height: 30),

          _buildSkillCategory(context, 'Networking & Tools', [
            ['Cisco', Icons.router, Colors.indigo],
            ['Git', Icons.terminal, Colors.deepOrange],
            ['VS Code', Icons.computer, Colors.blueAccent],
            ['Figma', Icons.brush, Colors.purpleAccent],
          ]),
        ],
      ),
    );
  }

  // 🔹 Each Skill Category Section
  Widget _buildSkillCategory(
    BuildContext context,
    String title,
    List<List<dynamic>> skills,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey.shade900 : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withOpacity(0.5)
                : Colors.grey.withOpacity(0.25),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category title
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.orange.shade200 : Colors.black87,
            ),
          ),
          const SizedBox(height: 18),

          // Skills (3 per row)
          LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount = 3;
              final spacing = 14.0;
              final itemWidth =
                  (constraints.maxWidth - spacing * (crossAxisCount - 1)) /
                  crossAxisCount;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: skills.map((skill) {
                  return SizedBox(
                    width: itemWidth,
                    child: _buildSkillCard(
                      skill[0],
                      skill[1],
                      skill[2],
                      isDark,
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  // 🔹 Skill Card
  Widget _buildSkillCard(
    String skill,
    IconData icon,
    Color color,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey.shade800 : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withOpacity(0.4)
                : Colors.grey.withOpacity(0.25),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: color.withOpacity(0.4), width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 28, color: color),
          const SizedBox(height: 8),
          Text(
            skill,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : color,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
