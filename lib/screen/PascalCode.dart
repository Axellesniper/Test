import 'package:flutter/material.dart';
import 'package:learning/database/Pascal/Quiz/Boucles.dart';
import 'package:learning/database/Pascal/Quiz/Fonction.dart';
import 'package:learning/database/Pascal/Quiz/Procedure.dart';
import 'package:learning/database/Pascal/Quiz/Programmebase.dart';
import 'package:learning/database/Pascal/Quiz/Tableaux.dart';
import 'package:learning/database/Pascal/Quiz/condition.dart';
import 'package:learning/database/models/item.dart';
import 'package:learning/screen/Logic/Lvsrceen.dart';

class Pascalcode extends StatefulWidget {
  const Pascalcode({super.key});

  @override
  State<Pascalcode> createState() => _PascalcodeState();
}

class _PascalcodeState extends State<Pascalcode> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF070B1F),
      body: Stack(
        children: [
          Positioned(
            top: -100,
            left: -50,
            child: Container(
              width: 230,
              height: 230,
              decoration: BoxDecoration(
                color: const Color(0xFF38BDF8).withOpacity(0.14),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: 120,
            right: -70,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                color: const Color(0xFF22C55E).withOpacity(0.10),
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
                  /// HEADER
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFF121933),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.all(14),
                        ),
                        icon: const Icon(Icons.arrow_back_rounded),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Pascal',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Apprentissage du langage Pascal.',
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

                  /// HERO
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
                          'Organisation des cours Pascal',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Progresse du plus simple au plus avance avec une structure claire.',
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
                    'Categories',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 18),

                  /// BASE
                  buildItem(
                    Icons.code_rounded,
                    'Bases',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Basescreenlv(
                            list: basePlist,
                            title: 'Bases',
                            subtitle: 'Fondations du langage Pascal.',
                            heroTitle: 'Niveaux de base',
                            heroDescription:
                                'Variables, affichage, operations simples.',
                            topGlowColor: const Color(0xFF38BDF8),
                            sideGlowColor: const Color(0xFF2563EB),
                            heroBorderColor: const Color(0xFF304C7E),
                            heroTextColor: const Color(0xFFD5E2FF),
                            accentStartColor: const Color(0xFF38BDF8),
                            accentEndColor: const Color(0xFF2563EB),
                            splashColor: const Color(0xFF38BDF8),
                            heroGradientColors: const [
                              Color(0xFF132848),
                              Color(0xFF0C142C),
                            ],
                          ),
                        ),
                      );
                    },
                    subtitle: 'Variables, affichage, operations.',
                    accentColor: const Color(0xFF38BDF8),
                  ),

                  const SizedBox(height: 16),

                  /// CONDITIONS
                  buildItem(
                    Icons.rule_rounded,
                    'Conditions',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Basescreenlv(
                            list: conditionPlist,
                            title: 'Conditions',
                            subtitle: 'Tests et choix logiques.',
                            heroTitle: 'Niveaux conditions',
                            heroDescription: 'If, else, comparaisons.',
                            topGlowColor: const Color(0xFFF59E0B),
                            sideGlowColor: const Color(0xFFFB7185),
                            heroBorderColor: const Color(0xFF7A5217),
                            heroTextColor: const Color(0xFFFFE7C2),
                            accentStartColor: const Color(0xFFF59E0B),
                            accentEndColor: const Color(0xFFB45309),
                            splashColor: const Color(0xFFF59E0B),
                            heroGradientColors: const [
                              Color(0xFF3A240C),
                              Color(0xFF1E1407),
                            ],
                          ),
                        ),
                      );
                    },
                    subtitle: 'Conditions et logique.',
                    accentColor: const Color(0xFFF59E0B),
                  ),

                  const SizedBox(height: 16),

                  /// BOUCLES
                  buildItem(
                    Icons.loop_rounded,
                    'Boucles',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Basescreenlv(
                            list: bouclesPlist,
                            title: 'Boucles',
                            subtitle: 'Repetitions et iterations.',
                            heroTitle: 'Niveaux boucles',
                            heroDescription: 'For, while, repetition.',
                            topGlowColor: const Color(0xFF22C55E),
                            sideGlowColor: const Color(0xFF0EA5E9),
                            heroBorderColor: const Color(0xFF29534A),
                            heroTextColor: const Color(0xFFD7FBEF),
                            accentStartColor: const Color(0xFF22C55E),
                            accentEndColor: const Color(0xFF15803D),
                            splashColor: const Color(0xFF22C55E),
                            heroGradientColors: const [
                              Color(0xFF123229),
                              Color(0xFF0C1826),
                            ],
                          ),
                        ),
                      );
                    },
                    subtitle: 'Boucles et repetition.',
                    accentColor: const Color(0xFF22C55E),
                  ),

                  const SizedBox(height: 16),

                  /// PROCEDURES
                  buildItem(
                    Icons.settings_rounded,
                    'Procedures',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Basescreenlv(
                            list: procedurePlist,
                            title: 'Procedures',
                            subtitle: 'Organisation du code.',
                            heroTitle: 'Niveaux procedures',
                            heroDescription: 'Decoupage du programme.',
                            topGlowColor: const Color(0xFFA78BFA),
                            sideGlowColor: const Color(0xFF38BDF8),
                            heroBorderColor: const Color(0xFF5D49A8),
                            heroTextColor: const Color(0xFFE8DDFF),
                            accentStartColor: const Color(0xFFA78BFA),
                            accentEndColor: const Color(0xFF7C3AED),
                            splashColor: const Color(0xFFA78BFA),
                            heroGradientColors: const [
                              Color(0xFF2B1E53),
                              Color(0xFF171029),
                            ],
                          ),
                        ),
                      );
                    },
                    subtitle: 'Procedures et modularite.',
                    accentColor: const Color(0xFFA78BFA),
                  ),

                  const SizedBox(height: 16),

                  /// FONCTIONS
                  buildItem(
                    Icons.functions_rounded,
                    'Fonctions',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Basescreenlv(
                            list: functionPlist,
                            title: 'Fonctions',
                            subtitle: 'Retour de valeurs.',
                            heroTitle: 'Niveaux fonctions',
                            heroDescription: 'Fonctions avec return.',
                            topGlowColor: const Color(0xFFFB7185),
                            sideGlowColor: const Color(0xFFF43F5E),
                            heroBorderColor: const Color(0xFF7F1D1D),
                            heroTextColor: const Color(0xFFFFE4E6),
                            accentStartColor: const Color(0xFFFB7185),
                            accentEndColor: const Color(0xFFBE123C),
                            splashColor: const Color(0xFFFB7185),
                            heroGradientColors: const [
                              Color(0xFF3A0F16),
                              Color(0xFF1F0A0E),
                            ],
                          ),
                        ),
                      );
                    },
                    subtitle: 'Fonctions et resultats.',
                    accentColor: const Color(0xFFFB7185),
                  ),
                  const SizedBox(height: 16),

                  /// TABLEAUX
                  buildItem(
                    Icons.table_chart_rounded,
                    'Tableaux',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Basescreenlv(
                            list: tableauPlist,
                            title: 'Tableaux',
                            subtitle: 'Manipulation de plusieurs valeurs.',
                            heroTitle: 'Niveaux tableaux',
                            heroDescription:
                                'Parcours des tableaux, recherche, tri.',
                            topGlowColor: const Color(0xFF0EA5E9),
                            sideGlowColor: const Color(0xFF38BDF8),
                            heroBorderColor: const Color(0xFF1E3A8A),
                            heroTextColor: const Color(0xFFE0F2FE),
                            accentStartColor: const Color(0xFF0EA5E9),
                            accentEndColor: const Color(0xFF0369A1),
                            splashColor: const Color(0xFF0EA5E9),
                            heroGradientColors: const [
                              Color(0xFF0B2447),
                              Color(0xFF071A2E),
                            ],
                          ),
                        ),
                      );
                    },
                    subtitle: 'Tableaux, tri, recherche.',
                    accentColor: const Color(0xFF0EA5E9),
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
