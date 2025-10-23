import 'package:test/test.dart';
import "../lib/domain/quiz.dart";

  List<String> players=["The Best","Ronan"
  ];

  List<Question> questions = [
    Question(
        title: "Who is the GOAT", 
        choices: ["Messi", "ROnaldo", "Neymar"], 
        goodChoice: "Messi",
        point:50),
    Question(
        title: "Have ronaldo won a world cup", 
        choices: ["No", "Yes", "Don't know"], 
        goodChoice: "No"),
  ];

  Quiz quiz = Quiz(questions: questions);

main() {
  test('Test pass', () {
    List<String> choices=["Messi","No"];

    for(String name in players){
      quiz.addPlayer(name);
      Player player = quiz.players.firstWhere((p) => p.name == name);

      // Do something
      for(int i=0;i<questions.length;i++){
        player.addAnswer(Answer(question: questions[i].id, answerChoice: choices[i]));
      }
      double x = player.getScoreInPercentage(quiz.questions);
      int y = player.getScoreInPoint(quiz.questions);

      // Check something
      expect(x, equals(100));
      expect(y, equals(51));
    };
  });

}
