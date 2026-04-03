import 'package:flutter/material.dart';
import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Exitems.dart';

class QuizDocSheet extends StatefulWidget {
  final Docmodel docmodel;
  const QuizDocSheet({super.key, required this.docmodel});

  @override
  State<QuizDocSheet> createState() => _QuizDocSheetState();
}

class _QuizDocSheetState extends State<QuizDocSheet> {
  int index = 0;
  int? selectedIndex;
  @override
  Widget build(BuildContext context) {
    final doc = widget.docmodel;
    final questions = doc.questions[index];
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0C1430),
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFF2A355F),
                borderRadius: BorderRadius.circular(99),
              ),
            ),
          ),
          const SizedBox(height: 20),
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
                  border: Border.all(color: const Color(0xFF212D52)),
                ),
                child: const Text(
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
                          backgroundColor: const Color(0xFF10162D),
                          isScrollControlled: true,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(24),
                            ),
                          ),
                          builder: (context) => ExplanationSheet(
                            explanation: questions.explanation,
                          ),
                        );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0D1328),
                  foregroundColor: const Color(0xFF9FC2FF),
                  disabledBackgroundColor: const Color(0xFF0D1328),
                  disabledForegroundColor: const Color(
                    0xFF9FC2FF,
                  ).withOpacity(0.3),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: const BorderSide(color: Color(0xFF212D52)),
                  ),
                ),
                child: const Text(
                  "Voir l'explication",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: (index + 1) / doc.questions.length,
              minHeight: 6,
              backgroundColor: const Color(0xFF1E2D5A),
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFF2563EB),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            questions.question,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              height: 1.35,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 20),
          ...List.generate(4, (i) {
            final label = String.fromCharCode(65 + i);
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Material(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(18),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: selectedIndex == null
                      ? () {
                          setState(() {
                            selectedIndex = i;
                            if (i == questions.answerIndex) {}
                          });
                        }
                      : null,
                  splashColor: const Color(0xFF2563EB).withOpacity(0.12),
                  highlightColor: const Color(0xFF2563EB).withOpacity(0.05),
                  child: Ink(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: const Color(0xFF0D1328),
                      border: Border.all(
                        color: selectedIndex != null
                            ? i == questions.answerIndex
                                  ? Color(0xFF22C55E)
                                  : selectedIndex == i
                                  ? const Color(0xFFEF4444)
                                  : const Color(0xFF212D52)
                            : const Color(0xFF212D52),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [Color(0xFF38BDF8), Color(0xFF2563EB)],
                              ),
                            ),
                            child: Center(
                              child: Text(
                                label,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              questions.options[i],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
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
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: selectedIndex != null
                  ? () {
                      if (index < doc.questions.length - 1) {
                        setState(() {
                          index++;
                          selectedIndex = null;
                        });
                      } else {
                        Navigator.pop(context, true);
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
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
