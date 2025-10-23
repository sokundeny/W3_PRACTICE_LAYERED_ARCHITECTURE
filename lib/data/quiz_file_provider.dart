import 'dart:io';
import 'dart:convert';
import '../domain/quiz.dart';

class QuizRepository {
 final String filePath;
 QuizRepository(this.filePath);
 Quiz readQuiz() {
 final file = File(filePath);
 final content = file.readAsStringSync();
 final data = jsonDecode(content);
 // Map JSON to domain objects
 var questionsJson = data['questions'] as List;
 var questions = questionsJson.map((q) {
 return Question(
 title: q['title'],
 choices: List<String>.from(q['choices']),

 goodChoice: q['goodChoice'],
 point: q['point'],
 );
 }).toList();
 return Quiz(questions: questions);
 }
  void writeQuiz(Quiz quiz) {
    final file = File(filePath);

    final data = {
      'id':quiz.id,
      'questions': quiz.questions.map((q) => {
        'title': q.title,
        'choices': q.choices,
        'goodChoice': q.goodChoice,
        'point': q.point,
      }).toList(),
    };

    file.writeAsStringSync(JsonEncoder.withIndent('  ').convert(data));
  }
}
