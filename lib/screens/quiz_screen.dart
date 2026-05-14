import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/quiz_provider.dart';
import '../data/questions.dart';
import 'result_screen.dart';

class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({super.key});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  Timer? _timer;        // the timer object
  int _timeLeft = 15;   // seconds remaining

  @override
  void initState() {
    super.initState();
    _startTimer(); // start when screen opens
  }

  void _startTimer() {
    _timer?.cancel(); // cancel any existing timer first
    setState(() => _timeLeft = 15); // reset to 15

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeLeft == 0) {
        timer.cancel();
        _onTimeUp();
      } else {
        setState(() => _timeLeft--);
      }
    });
  }

  void _onTimeUp() {
    // auto move to next question
    ref.read(quizProvider.notifier).nextQuestion();
    
    final quiz = ref.read(quizProvider);
    if (!quiz.isFinished) {
      _startTimer(); // start timer for next question
    }
  }

  @override
  void dispose() {
    _timer?.cancel(); // always cancel timer when leaving screen!
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final quiz = ref.watch(quizProvider);
    final question = questions[quiz.currentIndex];

    if (quiz.isFinished) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const ResultScreen()),
        );
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Question ${quiz.currentIndex + 1}/${questions.length}"),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LinearProgressIndicator(
              value: (quiz.currentIndex + 1) / questions.length,
            ),
            const SizedBox(height: 16),

            // Timer + Score row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Timer circle
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _timeLeft <= 5
                        ? Colors.red.shade100  // red when low!
                        : Colors.grey.shade100,
                  ),
                  child: Text(
                    "$_timeLeft",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: _timeLeft <= 5 ? Colors.red : Colors.black,
                    ),
                  ),
                ),
                Text(
                  "Score: ${quiz.score}",
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 32),

            Text(
              question.question,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 32),

            ...List.generate(question.options.length, (i) {
              return _buildOption(quiz, i, question);
            }),

            const Spacer(),

            if (quiz.selectedAnswer != null)
              FilledButton(
                onPressed: () {
                  _timer?.cancel(); // stop timer when user clicks next
                  ref.read(quizProvider.notifier).nextQuestion();

                  final updatedQuiz = ref.read(quizProvider);
                  if (!updatedQuiz.isFinished) {
                    _startTimer(); // start for next question
                  }
                },
                child: Text(
                  quiz.currentIndex == questions.length - 1
                      ? "See Results"
                      : "Next Question",
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(QuizState quiz, int index, question) {
    final isSelected = quiz.selectedAnswer == index;
    final isCorrect = index == question.correctIndex;
    final isAnswered = quiz.selectedAnswer != null;

    Color? color;
    if (isAnswered) {
      if (isCorrect) color = Colors.green;
      else if (isSelected) color = Colors.red;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: color?.withOpacity(0.1),
          side: BorderSide(color: color ?? Colors.grey.shade300, width: 2),
          padding: const EdgeInsets.all(16),
        ),
        onPressed: isAnswered
            ? null
            : () {
                _timer?.cancel(); // stop timer when answered!
                ref.read(quizProvider.notifier).selectAnswer(index);
              },
        child: Text(
          question.options[index],
          style: TextStyle(
            color: color,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}