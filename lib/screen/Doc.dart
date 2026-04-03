import 'package:flutter/material.dart';
import 'package:learning/database/models/item.dart';
import 'package:learning/screen/AlgoPresentation.dart';
import 'package:learning/screen/LogAl.dart';
import 'package:learning/screen/Pascal.dart';

class Doc extends StatefulWidget {
  const Doc({super.key});

  @override
  State<Doc> createState() => _DocState();
}

class _DocState extends State<Doc> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF070B1F),
      body: Stack(
        children: [
          Positioned(
            top: -100,
            right: -50,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                color: const Color(0xFF38BDF8).withOpacity(0.14),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: 220,
            left: -70,
            child: Container(
              width: 190,
              height: 190,
              decoration: BoxDecoration(
                color: const Color(0xFF22C55E).withOpacity(0.10),
                shape: BoxShape.circle,
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Material(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Ink(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [Color(0xFF1B2548), Color(0xFF101833)],
                              ),
                              border: Border.all(
                                color: const Color(0xFF31406C),
                              ),
                            ),
                            child: const Icon(
                              Icons.arrow_back_rounded,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Documentation',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Choix des contenus a explorer et a comprendre.',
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
                        colors: [Color(0xFF172652), Color(0xFF0D1531)],
                      ),
                      border: Border.all(color: const Color(0xFF30436F)),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Espace de cours',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Retrouve ici les grandes notions a comprendre avant la pratique : logique, algorithme, fonctionnement des langages et bases du Pascal.',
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
                    'Options',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Selection des parcours de comprehension disponibles.',
                    style: TextStyle(
                      color: Color(0xFF93A4C9),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 18),
                  buildItem(
                    Icons.psychology_alt_outlined,
                    'Comprendre la logique algorithmique',
                    () {
                       Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Logal(),
                        ),
                      );
                    },
                    subtitle:
                        'Bases du raisonnement, ordre des etapes et maniere de construire une solution claire.',
                    accentColor: const Color(0xFF38BDF8),
                  ),
                  const SizedBox(height: 16),
                  buildItem(
                    Icons.account_tree_outlined,
                    'Comprendre l algorithme',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Algopresentation(),
                        ),
                      );
                    },
                    subtitle:
                        'Definition, structure, etapes et logique d execution d un algorithme simple.',
                    accentColor: const Color(0xFFF59E0B),
                  ),
                  const SizedBox(height: 16),
                  buildItem(
                    Icons.menu_book_rounded,
                    'Comprendre le Pascal',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Pascal(),
                        ),
                      );
                    },
                    subtitle:
                        'Presentation de la structure d un programme Pascal et des regles de base a connaitre.',
                    accentColor: const Color(0xFFA78BFA),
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