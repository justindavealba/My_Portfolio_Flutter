import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileSection extends StatelessWidget {
  const ProfileSection({super.key});

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final titleColor = isDark ? Colors.orange.shade200 : Colors.white;
    final descColor = isDark
        ? Colors.orange.shade100
        : Colors.white.withOpacity(0.95);

    return Container(
      height: 520,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // 👇 Background image
          Image.asset('assets/images/profile2.png', fit: BoxFit.cover),

          // 👇 Gradient shadow at the bottom
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.9)],
                ),
              ),
            ),
          ),

          // 👇 Profile details
          Padding(
            padding: const EdgeInsets.only(top: 200),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Justin Dave A. Alba',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: titleColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 0),
                Container(
                  width: 60,
                  height: 3,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isDark
                          ? [Colors.orange, Colors.yellow]
                          : [Colors.blue, Colors.purple],
                    ),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isDark
                          ? [Colors.orange, Colors.yellow]
                          : [Colors.blue, Colors.purple],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'BSIT - 3rd Year • Section A',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.black : Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'I’m a developer who’s always open to learning new programming languages and frameworks. Every project is a chance to grow.',
                    style: TextStyle(
                      fontSize: 15,
                      fontStyle: FontStyle.italic,
                      color: descColor,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 10),

                // 👇 Social Media Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SocialIconButton(
                      assetPath: 'assets/images/tiktok.png',
                      url:
                          'https://www.tiktok.com/@justineeeeyyyy?_t=ZS-90GnA2SENNM&_r=1',
                      onPressed: _launchUrl,
                    ),
                    const SizedBox(width: 16),
                    SocialIconButton(
                      assetPath: 'assets/images/facebook.png',
                      url: 'https://www.facebook.com/share/16YeHPURKc/',
                      onPressed: _launchUrl,
                    ),
                    const SizedBox(width: 16),
                    SocialIconButton(
                      assetPath: 'assets/images/instagram.png',
                      url:
                          'https://www.instagram.com/just.url?igsh=dXlkbWVmem5sZzRr',
                      onPressed: _launchUrl,
                    ),
                    const SizedBox(width: 16),
                    SocialIconButton(
                      assetPath: 'assets/images/github.png',
                      url: 'https://github.com/justindavealba',
                      onPressed: _launchUrl,
                    ),
                  ],
                ),
                const SizedBox(height: 15),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SocialIconButton extends StatelessWidget {
  final String assetPath;
  final String url;
  final Future<void> Function(String) onPressed;

  const SocialIconButton({
    super.key,
    required this.assetPath,
    required this.url,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onPressed(url),
      borderRadius: BorderRadius.circular(30),
      child: Image.asset(
        assetPath,
        width: 40, // fixed size, not responsive
        height: 40,
        fit: BoxFit.contain,
      ),
    );
  }
}
