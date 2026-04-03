import 'package:flutter/material.dart';

class VictoryDialog extends StatelessWidget {
  final int score;
  final int totalQuestions;

  const VictoryDialog({
    super.key,
    required this.score,
    required this.totalQuestions,
  });

  int get stars {
    if (totalQuestions == 0) {
      return 0;
    }

    final ratio = score / totalQuestions;

    if (ratio >= 0.8) {
      return 3;
    }
    if (ratio >= 0.5) {
      return 2;
    }
    if (ratio > 0) {
      return 1;
    }
    return 0;
  }

  String get mention {
    if (stars == 3) {
      return 'Excellent';
    }
    if (stars == 2) {
      return 'Bien joue';
    }
    if (stars == 1) {
      return 'Continue';
    }
    return 'Essaie encore';
  }

  String get message {
    if (stars == 3) {
      return 'Tres bon resultat sur ce niveau.';
    }
    if (stars == 2) {
      return 'Le niveau est globalement bien compris.';
    }
    if (stars == 1) {
      return 'Une partie est comprise, il faut encore s entrainer.';
    }
    return 'Le niveau peut etre refait pour mieux memoriser.';
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFF10162D),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      contentPadding: const EdgeInsets.all(22),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 78,
            height: 78,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFFDE68A), Color(0xFFF59E0B)],
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x33F59E0B),
                  blurRadius: 22,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: const Icon(
              Icons.emoji_events_rounded,
              color: Color(0xFF5B3A00),
              size: 40,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Victoire',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (index) {
              final enabled = index < stars;

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Icon(
                  Icons.star_rounded,
                  size: 34,
                  color: enabled
                      ? const Color(0xFFFACC15)
                      : const Color(0xFF39405E),
                ),
              );
            }),
          ),
          const SizedBox(height: 14),
          Text(
            mention,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFFD5E2FF),
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '$score / $totalQuestions bonnes reponses',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF9FB1D9),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFFAAB6D3),
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
Navigator.pop(context); 
Navigator.pop(context); 


              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2563EB),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                'Continuer',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

