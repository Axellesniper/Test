import 'package:flutter/material.dart';
import 'package:learning/database/models/Exitems.dart';
import 'package:learning/database/models/Level.dart';
import 'package:learning/database/models/Vic.dart';

class QuizB extends StatefulWidget {
  final Level level;

  const QuizB({super.key, required this.level});

  @override
  State<QuizB> createState() => _QuizState();
}

class _QuizState extends State<QuizB> {
  int index = 0;
  int? selectedIndex;
  int score = 0;
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = widget.level.questions[index];
    final currentQuestion = index + 1;
    final totalQuestions = widget.level.questions.length;
    final progress = totalQuestions == 0
        ? 0.0
        : currentQuestion / totalQuestions;

    return Scaffold(
      backgroundColor: const Color(0xFF070B1F),
      body: Stack(
        children: [
          Positioned(
            top: -100,
            left: -60,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                color: const Color(0xFF38BDF8).withOpacity(0.10),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: 110,
            right: -70,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                color: const Color(0xFF22C55E).withOpacity(0.08),
                shape: BoxShape.circle,
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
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
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Quiz',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Niveau ${widget.level.levelNumber}',
                              style: const TextStyle(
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.level.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 21,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Question $currentQuestion / $totalQuestions',
                          style: const TextStyle(
                            color: Color(0xFFD5E2FF),
                            fontSize: 14,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 14),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 8,
                            backgroundColor: Colors.white.withOpacity(0.10),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              Color(0xFF38BDF8),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFF171D38), Color(0xFF10162D)],
                          ),
                          border: Border.all(
                            color: const Color(0xFF2A355F),
                            width: 1.2,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x22000000),
                              blurRadius: 18,
                              offset: Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF0D1328),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: const Color(0xFF212D52),
                                    ),
                                  ),
                                  child: Text(
                                    'Question',
                                    style: TextStyle(
                                      color: Color(0xFF9FC2FF),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                ElevatedButton(
                                  onPressed: selectedIndex != null
                                      ? () {
                                          showModalBottomSheet(
                                            context: context,
                                            backgroundColor: const Color(
                                              0xFF10162D,
                                            ),
                                            isScrollControlled: true,
                                            shape: const RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.vertical(
                                                    top: Radius.circular(24),
                                                  ),
                                            ),
                                            builder: (context) =>
                                                ExplanationSheet(
                                                  explanation: q.explanation,
                                                ),
                                          );
                                        }
                                      : null,

                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF0D1328),
                                    foregroundColor: const Color(0xFF9FC2FF),
                                    elevation: 0,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      side: const BorderSide(
                                        color: Color(0xFF212D52),
                                      ),
                                    ),
                                  ),
                                  child: const Text(
                                    "Voir l'explication",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              q.question,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                height: 1.35,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 20),
                            ...List.generate(q.options.length, (i) {
                              final optionLabel = String.fromCharCode(65 + i);
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Material(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(20),
                                  clipBehavior: Clip.antiAlias,
                                  child: Ink(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: const Color(0xFF0D1328),
                                      border: Border.all(
                                        color: selectedIndex != null
                                            ? i == q.answerIndex
                                                  ? Color(0xFF22C55E)
                                                  : selectedIndex == i
                                                  ? const Color(0xFFEF4444)
                                                  : const Color(0xFF212D52)
                                            : const Color(0xFF212D52),
                                      ),
                                    ),
                                    child: InkWell(
                                      onTap: selectedIndex == null
                                          ? () {
                                              setState(() {
                                                selectedIndex = i;
                                                if (i == q.answerIndex) {
                                                  score++;
                                                }
                                              });
                                            }
                                          : null,

                                      splashColor: const Color(
                                        0xFF38BDF8,
                                      ).withOpacity(0.12),
                                      highlightColor: const Color(
                                        0xFF38BDF8,
                                      ).withOpacity(0.05),
                                      child: Padding(
                                        padding: const EdgeInsets.all(16),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              width: 34,
                                              height: 34,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                gradient: const LinearGradient(
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.bottomRight,
                                                  colors: [
                                                    Color(0xFF38BDF8),
                                                    Color(0xFF2563EB),
                                                  ],
                                                ),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  optionLabel,
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.w800,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 14),
                                            Expanded(
                                              child: Text(
                                                q.options[i],
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 15,
                                                  height: 1.4,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: selectedIndex != null
                          ? () {
                              if (index == widget.level.questions.length - 1) {
                                showDialog(
                                  context: context,
                                  builder: (context) => VictoryDialog(
                                    score: score,
                                    totalQuestions:
                                        widget.level.questions.length,
                                  ),
                                );
                              } else {
                                setState(() {
                                  index++;
                                  selectedIndex = null;
                                });
                              }
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2563EB),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      child: const Text(
                        'Suivant',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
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
