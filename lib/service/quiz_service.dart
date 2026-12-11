import '../model/question.dart';
import '../model/quiz.dart';
import '../model/recordAnswer.dart';

class QuizService {
  late Quiz quiz;

  final List<RecordAnswer> recordAnswers = []; //store select answer

  QuizService() {
    _createQuestion();
  }

  void _createQuestion() {
    Question q1 = const Question(
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
      id: 'Q1',
    );
    Question q2 = const Question(
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
      id: 'Q2',
    );

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }

  // record player answer
  void setRecordAnswer(String questionId, String choiceId) {
    recordAnswers.add(
      RecordAnswer(questionId: questionId, selectedAnswer: choiceId),
    );
  }



}
