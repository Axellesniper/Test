import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      body: SafeArea(
        child: Center(
          child: Container(
            width: size.width * 0.9,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1F3A),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF2D3454), width: 1),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Bienvenue",
                  style: TextStyle(
                    color: Color(0xFFE2E8F0),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 16),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Niveau 3",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "Intermédiaire",
                      style: TextStyle(
                        color: Color(0xFF60A5FA),
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: const LinearProgressIndicator(
                        value: 0.6,
                        minHeight: 6,
                        backgroundColor: Color(0xFF2D3454),
                        valueColor: AlwaysStoppedAnimation(Color(0xFF60A5FA)),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                buildItem(Icons.menu_book_outlined, "Documentation"),
                const SizedBox(height: 12),

                buildItem(Icons.psychology_outlined, "Quiz logique"),
                const SizedBox(height: 12),

                buildItem(Icons.code, "Quiz codage"),
                const SizedBox(height: 12),

                buildItem(Icons.emoji_events_outlined, "Quiz challenge"),
                const SizedBox(height: 12),

                buildItem(Icons.sports_esports_outlined, "Jeux d'essai"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildItem(IconData icon, String text) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFF2D3454),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: const Color(0xFF60A5FA), size: 22),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Color(0xFFE2E8F0),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}