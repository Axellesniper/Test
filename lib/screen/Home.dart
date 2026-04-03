import 'package:flutter/material.dart';
import 'package:learning/database/models/item.dart';
import 'package:learning/screen/Doc.dart';
import 'package:learning/screen/PascalCode.dart';
import 'package:learning/screen/logic.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF070B1F),
      body: Stack(
        children: [
          Positioned(
            top: -90,
            right: -40,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                color: const Color(0xFF3B82F6).withOpacity(0.16),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: 150,
            left: -60,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                color: const Color(0xFF14B8A6).withOpacity(0.10),
                shape: BoxShape.circle,
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFF1F2A52), Color(0xFF101833)],
                          ),
                          border: Border.all(color: const Color(0xFF31406C)),
                        ),
                        child: const Icon(
                          Icons.school_rounded,
                          color: Color(0xFF8BC4FF),
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Accueil',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Acces rapide aux sections principales.',
                              style: TextStyle(
                                color: Color(0xFFAAB6D3),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF16244A), Color(0xFF0C1430)],
                      ),
                      border: Border.all(color: const Color(0xFF2E4170)),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Espace principal',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Documentation, logique et codage regroupes dans une interface simple et claire.',
                          style: TextStyle(
                            color: Color(0xFFD5E2FF),
                            fontSize: 14,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Sections',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Navigation vers les principaux espaces de travail.',
                    style: TextStyle(
                      color: Color(0xFF93A4C9),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 18),
                  buildItem(
                    Icons.menu_book_outlined,
                    'Documentation',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Doc()),
                      );
                    },
                    subtitle: 'Reference des notions et contenus importants.',
                    accentColor: const Color(0xFF38BDF8),
                  ),
                  const SizedBox(height: 16),
                  buildItem(
                    Icons.psychology_outlined,
                    'Logique',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Logic(),
                        ),
                      );
                    },
                    subtitle: 'Organisation par categories et niveaux progressifs.',
                    accentColor: const Color(0xFF22C55E),
                  ),
                  const SizedBox(height: 16),
                  buildItem(
                    Icons.code_rounded,
                    'Codage',
                    () {
                         Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Pascalcode(),
                        ),
                      );
                    },
                    subtitle: 'Espace dedie a la pratique et a l ecriture du code.',
                    accentColor: const Color(0xFFF59E0B),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
