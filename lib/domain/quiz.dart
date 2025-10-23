import 'package:uuid/uuid.dart';

class Question{
  final String id;
  final String title;
  final List<String> choices;
  final String goodChoice;
  final int point;

  Question({String? id,required this.title, required this.choices, required this.goodChoice,this.point=1}) : id = id ?? const Uuid().v4();

}

class Answer{
  final String id;
  final String question;
  final String answerChoice;
  

  Answer({ String? id,required this.question, required this.answerChoice}): id = id ?? const Uuid().v4();

}

class Player {
  final String id;
  final String name;
  List<Answer> answers = [];

  Player({String? id,required this.name}) : id = id ?? const Uuid().v4();

  void addAnswer(Answer answer) {
    answers.add(answer);
  }

  int getScoreInPoint(List<Question> questions) {
    int total = 0;
    for (var ans in answers) {
      final q = questions.firstWhere((q) => q.id == ans.question);
      if (ans.answerChoice == q.goodChoice) {
        total += q.point;
      }
    }
    return total;
  }

  double getScoreInPercentage(List<Question> questions) {
    if (answers.isEmpty) return 0;
    int correct = 0;
    for (var ans in answers) {
      final q = questions.firstWhere((q) => q.id == ans.question);
      if (ans.answerChoice == q.goodChoice) correct++;
    }
    return (correct / questions.length) * 100;
  }
}

class Quiz {
  String id;
  List<Question> questions;
  List<Player> players = [];

  Quiz({String? id,required this.questions}): id = id ?? const Uuid().v4();
  
  void addPlayer(String name) {
    players.removeWhere((p) => p.name == name);
    players.add(Player(name: name));
  }

  List<Map<String, Object>> getLeaderboard() {
    return players.map((p) {
      return {
        'name': p.name,
        'points': p.getScoreInPoint(questions),
      };
    }).toList();
  }

  Question getQuestionById(String id) => questions.firstWhere((q) => q.id == id); 

  Answer? getAnswerById(String id) { 
    for (var p in players) { 
      for (var a in p.answers) { if (a.id == id) return a; } 
    } 
    return null; 
  }
}
