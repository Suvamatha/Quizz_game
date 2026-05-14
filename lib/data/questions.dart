import '../models/question.dart';

const List<Question> questions = [
  Question(
    question: "What is the capital city of Nepal?",
    options: ["Mumbai", "Kathmandu", "New Delhi", "Colombo"],
    correctIndex: 1
  ),
  Question(
    question: "Which widget has no mutable state?",
    options: ["StatefulWidget", "StatelessWidget", "Provider", "Builder"],
    correctIndex: 1,
  ),
  Question(
    question: "What does HTTP POST do?",
    options: ["Reads data", "Deletes data", "Creates data", "Updates data"],
    correctIndex: 2,
  ),
  Question(
    question: "What is Flutter written in?",
    options: ["Java", "Swift", "Dart", "Kotlin"],
    correctIndex: 2,
  ),
  Question(
    question: "Which database did we use in our project?",
    options: ["MySQL", "PostgreSQL", "Firebase", "MongoDB"],
    correctIndex: 3,
  ),
  Question(
    question: "Where is Mikasa Ackerman from?",
    options: ["Shiganshina District", "Troost District", "Stohess District", "Karanese District"],
    correctIndex: 0,
  ),
  Question(
    question: "who is mikasa Ackerman?",
    options: ["A soldier", "A titan", "A human", "A member of the Ackerman family"],
    correctIndex: 3,
  ),
  Question(
    question: "who is Eren Yeager?",
    options: ["A soldier", "A titan", "A human", "A member of the Yeager family"],
    correctIndex: 3,
  ),
];