import 'package:flutter/material.dart';
import 'package:learning/database/Algorithme/Doc/Boucles.dart';
import 'package:learning/database/Algorithme/Doc/Challenge.dart';
import 'package:learning/database/Algorithme/Doc/Condition.dart';
import 'package:learning/database/Algorithme/Doc/Foctions.dart';
import 'package:learning/database/Algorithme/Doc/Procedure.dart';
import 'package:learning/database/Algorithme/Doc/Programme.dart';
import 'package:learning/database/Algorithme/Doc/StructurAlgo.dart';
import 'package:learning/database/Algorithme/Doc/Tableaux.dart';
import 'package:learning/database/Algorithme/Doc/Variabledata.dart';
import 'package:learning/database/Algorithme/Doc/revision1.dart';
import 'package:learning/database/Algorithme/Doc/revision2.dart';
import 'package:learning/database/Algorithme/Doc/revision3.dart';
import 'package:learning/database/models/item.dart';
import 'package:learning/screen/CUP.dart';

class Algopresentation extends StatefulWidget {
  const Algopresentation({super.key});

  @override
  State<Algopresentation> createState() => _LogalState();
}

class _LogalState extends State<Algopresentation> {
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
                              'Cours',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Choisis un parcours pour apprendre.',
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
                          'Apprends les bases avant de passer a la pratique.',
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
                    'Parcours',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    'Selection des contenus a explorer et a comprendre.',
                    style: TextStyle(color: Color(0xFF93A4C9), fontSize: 13),
                  ),
                  const SizedBox(height: 18),
                  buildItem(
                    Icons.psychology_alt_outlined,
                    "Structure d'un Algorithme",
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: StructureAlgolist),
                        ),
                      );
                    },
                    subtitle: "Comprendre la structure d’un algorithme",
                    accentColor: const Color(0xFF38BDF8),
                  ),

                  const SizedBox(height: 16),

                  buildItem(
                    Icons.memory_rounded,
                    "Variable en Algorithme",
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: Variablelist),
                        ),
                      );
                    },
                    subtitle: "Apprendre les variables et leur utilisation",
                    accentColor: const Color(0xFF22C55E),
                  ),

                  const SizedBox(height: 16),

                  buildItem(
                    Icons.account_tree_outlined,
                    "Programme de base en Algorithme",
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: Programmebaselist),
                        ),
                      );
                    },
                    subtitle: "Créer des programmes simples en pseudo-code",
                    accentColor: const Color(0xFFF59E0B),
                  ),

                  const SizedBox(height: 16),

                  buildItem(
                    Icons.auto_awesome,
                    "Récapitulatif Structure / Programme / Variable",
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: Revision1list),
                        ),
                      );
                    },
                    subtitle: "Résumé des bases de l’algorithmique",
                    accentColor: const Color(0xFFA78BFA),
                  ),

                  const SizedBox(height: 16),

                  buildItem(
                    Icons.rule,
                    "Conditions",
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: Conditionlist),
                        ),
                      );
                    },
                    subtitle: "Comprendre les conditions (if, else)",
                    accentColor: const Color(0xFFEF4444),
                  ),

                  const SizedBox(height: 16),

                  buildItem(
                    Icons.loop,
                    "Boucles",
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: Bouclelist),
                        ),
                      );
                    },
                    subtitle: "Apprendre les boucles (for, while)",
                    accentColor: const Color(0xFF3B82F6),
                  ),

                  const SizedBox(height: 16),

                  buildItem(
                    Icons.summarize,
                    "Récapitulatif Boucles / Conditions",
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: Revision2list),
                        ),
                      );
                    },
                    subtitle: "Résumé des conditions et des boucles",
                    accentColor: const Color(0xFFF97316),
                  ),

                  const SizedBox(height: 16),

                  buildItem(
                    Icons.settings,
                    "Procédure",
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: Procedurelist),
                        ),
                      );
                    },
                    subtitle: "Créer et utiliser des procédures",
                    accentColor: const Color(0xFF14B8A6),
                  ),

                  const SizedBox(height: 16),

                  buildItem(
                    Icons.functions,
                    "Fonction",
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: Fonctionlist),
                        ),
                      );
                    },
                    subtitle: "Créer et utiliser des fonctions",
                    accentColor: const Color(0xFF8B5CF6),
                  ),

                  const SizedBox(height: 16),

                  buildItem(
                    Icons.table_chart,
                    "Tableaux",
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: Tableauxlist),
                        ),
                      );
                    },
                    subtitle: "Manipuler les tableaux (arrays)",
                    accentColor: const Color(0xFF10B981),
                  ),

                  const SizedBox(height: 16),

                  buildItem(
                    Icons.summarize_outlined,
                    "Récapitulatif Tableaux / Fonction / Procédure",
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: Revision3list),
                        ),
                      );
                    },
                    subtitle: "Résumé des fonctions, procédures et tableaux",
                    accentColor: const Color(0xFF6366F1),
                  ),

                  const SizedBox(height: 16),

                  buildItem(
                    Icons.dashboard_customize,
                    "Récapitulatif Général",
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: RevisionGlobalelist),
                        ),
                      );
                    },
                    subtitle: "Récapitulatif complet de l’algorithmique",
                    accentColor: const Color(0xFF111827),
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
