import 'package:flutter/material.dart';
import 'package:learning/database/Logic/Doc/CupData.dart';
import 'package:learning/database/Logic/Doc/Exemple.dart';
import 'package:learning/database/Logic/Doc/Methodedata.dart';
import 'package:learning/database/Logic/Doc/reflexiondata.dart';
import 'package:learning/database/models/item.dart';
import 'package:learning/screen/CUP.dart';

class Logal extends StatefulWidget {
  const Logal({super.key});

  @override
  State<Logal> createState() => _LogalState();
}

class _LogalState extends State<Logal> {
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
                    'Comprendre un probleme',
                    () {
                            Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: Cuplist,),
                        ),
                      );
                    },
                    subtitle: 'Bases du raisonnement.',
                    accentColor: const Color(0xFF38BDF8),
                  ),

                  const SizedBox(height: 16),

                  buildItem(
                    Icons.memory_rounded,
                    'La methode',
                    () {
                        Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: Methodelist,),
                        ),
                      );
                    },
                    subtitle: 'Lire et analyser un exercice.',
                    accentColor: const Color(0xFF22C55E),
                  ),

                  const SizedBox(height: 16),

                  buildItem(
                    Icons.account_tree_outlined,
                    'Schema de reflexion',
                    () {
                        Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>  Cup(doc: Srflist,),
                        ),
                      );
                    },
                    subtitle: 'Organiser les etapes.',
                    accentColor: const Color(0xFFF59E0B),
                  ),

                  const SizedBox(height: 16),

                  buildItem(
                    Icons.menu_book_rounded,
                    'Exemples',
                    () {
                         Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cup(doc: Exallist,)
                        ),
                      );
                    },
                    subtitle: 'Applications pratiques.',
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
