import 'dart:io';
import '../domain/quiz.dart';

class QuizConsole {
  Quiz quiz;

  QuizConsole({required this.quiz});

  void startQuiz() {
    print('--- Welcome to the Quiz ---\n');

    while (true) {
      stdout.write('Your Name: ');
      String? name = stdin.readLineSync();

      if (name == null || name.isEmpty) {
        print('\nGoodbye!');
        break;
      }

      quiz.addPlayer(name);
      final player = quiz.players.firstWhere((p) => p.name == name);

      for (var question in quiz.questions) {
        print('Question: ${question.title} - (${question.point} points)');
        print('Choices: [${question.choices.join(', ')}]');
        stdout.write('Your answer: ');
        String? userInput = stdin.readLineSync();

        if (userInput != null && userInput.isNotEmpty) {
          Answer answer = Answer(
            question: question.id,
            answerChoice: userInput,
          );
          player.addAnswer(answer);
        } else {
          print('No answer entered. Skipping question.');
        }
        print('');
      }

      double score = player.getScoreInPercentage(quiz.questions);
      int point = player.getScoreInPoint(quiz.questions);
      print("${player.name}, your Score in Percentage: ${score.toStringAsFixed(2)}%");
      print("${player.name}, your Score in Point: $point\n");
    }

    print('--- Leaderboard ---');
    for (var entry in quiz.getLeaderboard()) {
      print('Player: ${entry['name']}\tScore: ${entry['points']}');
    }
    print('--- Quiz Finished ---');
  }
}
