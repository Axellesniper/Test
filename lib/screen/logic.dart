import 'package:flutter/material.dart';
import 'package:learning/database/Logic/Quiz/Baselevel.dart';
import 'package:learning/database/Logic/Quiz/BoucleLevel.dart';
import 'package:learning/database/Logic/Quiz/ConditionLevel.dart';
import 'package:learning/database/Logic/Quiz/TableauLevel.dart';
import 'package:learning/database/models/item.dart';
import 'package:learning/screen/Logic/Lvsrceen.dart';

class Logic extends StatefulWidget {
  const Logic({super.key});

  @override
  State<Logic> createState() => _LogicState();
}

class _LogicState extends State<Logic> {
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
                color: const Color(0xFF22C55E).withOpacity(0.14),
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
                color: const Color(0xFF0EA5E9).withOpacity(0.10),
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
                              'Logique',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Selection des categories logiques.',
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
                        colors: [Color(0xFF123229), Color(0xFF0C1826)],
                      ),
                      border: Border.all(color: const Color(0xFF29534A)),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Organisation des exercices',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Classement des exercices par familles pour une progression plus lisible.',
                          style: TextStyle(
                            color: Color(0xFFD7FBEF),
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
                  const SizedBox(height: 6),
                  const Text(
                    'Chaque bloc correspond a une serie d exercices du meme type.',
                    style: TextStyle(
                      color: Color(0xFF93A4C9),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 18),
                  buildItem(
                    Icons.input_rounded,
                    'Entrees et affichages',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Basescreenlv(
                            list: base,
                            title: 'Bases',
                            subtitle: 'Liste des niveaux de base.',
                            heroTitle: 'Niveaux de base',
                            heroDescription:
                                'Chaque carte presente un niveau avec son numero, son titre et son objectif.',
                            topGlowColor: const Color(0xFF38BDF8),
                            sideGlowColor: const Color(0xFF22C55E),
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
                    subtitle: 'Travail sur la saisie, l affichage et les operations simples.',
                    accentColor: const Color(0xFF38BDF8),
                  ),
                  const SizedBox(height: 16),
                  buildItem(
                    Icons.loop_rounded,
                    'Boucles',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Basescreenlv(
                            list: boucleLevels,
                            title: 'Boucles',
                            subtitle:
                                'Liste des niveaux de la partie boucles.',
                            heroTitle: 'Niveaux de boucles',
                            heroDescription:
                                'Chaque carte presente un niveau de boucles avec son numero, son titre et son objectif.',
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
                    subtitle: 'Exercices autour des repetitions, suites et compteurs.',
                    accentColor: const Color(0xFF22C55E),
                  ),
                  const SizedBox(height: 16),
                  buildItem(
                    Icons.rule_rounded,
                    'Conditions',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Basescreenlv(
                            list: conditionLevels,
                            title: 'Conditions',
                            subtitle:
                                'Liste des niveaux de la partie conditions.',
                            heroTitle: 'Niveaux de conditions',
                            heroDescription:
                                'Chaque carte presente un niveau de conditions avec son numero, son titre et son objectif.',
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
                    subtitle: 'Exercices de test, comparaison et choix de cas.',
                    accentColor: const Color(0xFFF59E0B),
                  ),
                  const SizedBox(height: 16),
                  buildItem(
                    Icons.table_chart_rounded,
                    'Tableaux',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Basescreenlv(
                            list: tableauLevels,
                            title: 'Tableaux',
                            subtitle:
                                'Liste des niveaux de la partie tableaux.',
                            heroTitle: 'Niveaux de tableaux',
                            heroDescription:
                                'Chaque carte presente un niveau de tableaux avec son numero, son titre et son objectif.',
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
                    subtitle: 'Manipulation de plusieurs valeurs dans une meme structure.',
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
