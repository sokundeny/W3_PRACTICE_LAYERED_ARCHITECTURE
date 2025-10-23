 
import 'domain/quiz.dart';
import 'ui/quiz_console.dart';
import "./data/quiz_file_provider.dart";

void main() {

  QuizRepository qr=QuizRepository("quiz.json");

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
    Question(title: "King james or Jordan the GOAT", choices: ["King James","Jordan","Messi"], goodChoice: "King James")
  ];

  Quiz quiz_add = Quiz(questions: questions);

  qr.writeQuiz(quiz_add);

  Quiz quiz = qr.readQuiz();
  QuizConsole console = QuizConsole(quiz: quiz);

  console.startQuiz();
}
