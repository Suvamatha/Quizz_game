import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/quiz_provider.dart';
import '../data/questions.dart';
import 'quiz_screen.dart';

class ResultScreen extends ConsumerWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quiz = ref.watch(quizProvider);
    final total = questions.length;
    final score = quiz.score;
    final percentage = (score / total * 100).toInt();

    // message based on score
    String message;
    Color color;
    IconData icon;

    if (percentage >= 80) {
      message = "Excellent! 🔥";
      color = Colors.green;
      icon = Icons.emoji_events;
    } else if (percentage >= 50) {
      message = "Good Job! 👍";
      color = Colors.orange;
      icon = Icons.thumb_up;
    } else {
      message = "Keep Practicing! 💪";
      color = Colors.red;
      icon = Icons.refresh;
    }

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 80, color: color),
              const SizedBox(height: 24),

              Text(
                message,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 16),

              Text(
                "$score / $total",
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "$percentage% correct",
                style: const TextStyle(fontSize: 18, color: Colors.grey),
              ),
              const SizedBox(height: 48),

              FilledButton.icon(
                onPressed: () {
                  ref.read(quizProvider.notifier).resetQuiz();
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const QuizScreen()),
                  );
                },
                icon: const Icon(Icons.refresh),
                label: const Text("Play Again"),
              ),
              const SizedBox(height: 12),

              OutlinedButton.icon(
                onPressed: () {
                  ref.read(quizProvider.notifier).resetQuiz();
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                icon: const Icon(Icons.home),
                label: const Text("Go Home"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}