import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/questions.dart';
import '../models/question.dart';

class QuizState {
  final int currentIndex;
  final int score;
  final int? selectedAnswer;
  final bool isFinished;

  const QuizState({
    this.currentIndex = 0,
    this.score = 0,
    this.selectedAnswer,
    this.isFinished = false,
  });

  QuizState copyWith({
    int? currentIndex,
    int? score,
    int? selectedAnswer,
    bool? isFinished,
    bool clearSelectedAnswer = false,

  }){
    return QuizState(
      currentIndex: currentIndex?? this.currentIndex,
      score: score?? this.score,
      selectedAnswer: clearSelectedAnswer 
      ? null 
      : selectedAnswer ?? this.selectedAnswer,
      isFinished: isFinished?? this.isFinished,
    );
  }
}
//NotifierProvider
class QuizNotifier extends StateNotifier<QuizState> {
  QuizNotifier(): super(const QuizState ());

  // user selects an answer
  void selectAnswer(int index){
    if(state.selectedAnswer != null)return;

    final isCorrect =
      index == questions[state.currentIndex].correctIndex;

    state = state.copyWith(
      selectedAnswer: index,
      score: isCorrect ? state.score + 1 : state.score,
    );
  }

  void nextQuestion(){
    final isLast = state.currentIndex == questions.length - 1;

    if(isLast){
      state = state.copyWith(isFinished: true);
    }else {
      state = state.copyWith(
        currentIndex: state.currentIndex + 1,
        clearSelectedAnswer: true,
      );
    }
  } 
  //restart quiz
  void resetQuiz(){
    state = const QuizState();
  }
}
// Provider - connectes the Notifier to the UI
final quizProvider = StateNotifierProvider<QuizNotifier, QuizState>(
  (ref) => QuizNotifier(),
);