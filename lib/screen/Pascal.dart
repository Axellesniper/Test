import 'package:flutter/material.dart';
import 'package:learning/database/Pascal/Doc/BouclePascal.dart';
import 'package:learning/database/Pascal/Doc/ConditionPascal.dart';
import 'package:learning/database/Pascal/Doc/FonctionPascal.dart';
import 'package:learning/database/Pascal/Doc/ProcedurePascal.dart';
import 'package:learning/database/Pascal/Doc/ProgrammeBasePascal.dart';
import 'package:learning/database/Pascal/Doc/Revision1Pascal.dart';
import 'package:learning/database/Pascal/Doc/Revision2Pascal.dart';
import 'package:learning/database/Pascal/Doc/Revision3Pascal.dart';
import 'package:learning/database/Pascal/Doc/RevisionGlobalePascal.dart';
import 'package:learning/database/Pascal/Doc/StructureAlgoPascal.dart';
import 'package:learning/database/Pascal/Doc/TableauxPascal.dart';
import 'package:learning/database/Pascal/Doc/VariablesPascal.dart';
import 'package:learning/database/models/item.dart';
import 'package:learning/screen/CUP.dart';

class Pascal extends StatefulWidget {
  const Pascal({super.key});

  @override
  State<Pascal> createState() => _PascalState();
}

class _PascalState extends State<Pascal> {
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
                              'Cours Pascal',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Choisis une partie du cours MyPascal.',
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
                          'Parcours MyPascal',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Retrouve ici les notions Pascal, les exemples et les revisions progressives.',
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
                    'Structure d un programme MyPascal',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              Cup(doc: StructureAlgoPascallist),
                        ),
                      );
                    },
                    subtitle:
                        'Comprendre l ordre d un programme, les declarations et le bloc debut...fin.',
                    accentColor: const Color(0xFF38BDF8),
                  ),
                  const SizedBox(height: 16),
                  buildItem(
                    Icons.memory_rounded,
                    'Variables et types',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: VariablesPascallist),
                        ),
                      );
                    },
                    subtitle:
                        'Types, declarations, affectation, constantes, lecture et affichage en MyPascal.',
                    accentColor: const Color(0xFF22C55E),
                  ),
                  const SizedBox(height: 16),
                  buildItem(
                    Icons.account_tree_outlined,
                    'Programmes de base',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              Cup(doc: ProgrammeBasePascallist),
                        ),
                      );
                    },
                    subtitle:
                        'Lire, calculer, afficher et organiser un premier programme complet.',
                    accentColor: const Color(0xFFF59E0B),
                  ),
                  const SizedBox(height: 16),
                  buildItem(
                    Icons.auto_awesome,
                    'Revision 1',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: Revision1Pascallist),
                        ),
                      );
                    },
                    subtitle:
                        'Revision des bases : types, structure, affectation, lecture et trace simple.',
                    accentColor: const Color(0xFFA78BFA),
                  ),
                  const SizedBox(height: 16),
                  buildItem(
                    Icons.rule,
                    'Conditions en MyPascal',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: ConditionPascallist),
                        ),
                      );
                    },
                    subtitle:
                        'si, sinon, conditions composees, intervalles et choix multiples.',
                    accentColor: const Color(0xFFEF4444),
                  ),
                  const SizedBox(height: 16),
                  buildItem(
                    Icons.loop,
                    'Boucles en MyPascal',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: BouclePascallist),
                        ),
                      );
                    },
                    subtitle:
                        'Voir pour, tantque et repeter avec un exercice concret pour chaque type de boucle.',
                    accentColor: const Color(0xFF3B82F6),
                  ),
                  const SizedBox(height: 16),
                  buildItem(
                    Icons.summarize,
                    'Revision 2',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: Revision2Pascallist),
                        ),
                      );
                    },
                    subtitle:
                        'Revision melangee des conditions, des boucles, des compteurs et des erreurs classiques.',
                    accentColor: const Color(0xFFF97316),
                  ),
                  const SizedBox(height: 16),
                  buildItem(
                    Icons.functions,
                    'Fonctions',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: FonctionPascallist),
                        ),
                      );
                    },
                    subtitle:
                        'Parametres, valeur de retour, fonctions booleennes et recursion simple.',
                    accentColor: const Color(0xFF8B5CF6),
                  ),
                  const SizedBox(height: 16),
                  buildItem(
                    Icons.settings,
                    'Procedures',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: ProcedurePascallist),
                        ),
                      );
                    },
                    subtitle:
                        'Actions, parametres, passage par reference et organisation modulaire.',
                    accentColor: const Color(0xFF14B8A6),
                  ),
                  const SizedBox(height: 16),
                  buildItem(
                    Icons.table_chart,
                    'Tableaux en MyPascal',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: TableauxPascallist),
                        ),
                      );
                    },
                    subtitle:
                        'Declaration, parcours, moyenne, recherche, max, min et comptage.',
                    accentColor: const Color(0xFF10B981),
                  ),
                  const SizedBox(height: 16),
                  buildItem(
                    Icons.summarize_outlined,
                    'Revision 3',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: Revision3Pascallist),
                        ),
                      );
                    },
                    subtitle:
                        'Revision des fonctions, procedures, tableaux et programmes modulaires.',
                    accentColor: const Color(0xFF6366F1),
                  ),
                  const SizedBox(height: 16),
                  buildItem(
                    Icons.dashboard_customize,
                    'Revision globale',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              Cup(doc: RevisionGlobalePascallist),
                        ),
                      );
                    },
                    subtitle:
                        'Bilan general, relecture de programme et synthese complete du cours Pascal.',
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
