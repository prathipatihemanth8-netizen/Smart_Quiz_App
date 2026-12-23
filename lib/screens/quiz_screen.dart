
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:smart_quiz_app/data/quiz_question.dart';
import 'package:smart_quiz_app/models/question.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestionIndex = 0;
  int? selectedAnswerIndex;
  int score = 0;

  int remainingSeconds = 20;
  Timer? quizTimer;

  late List<Question> shuffledQuestions;

  Question get currentQuestion =>
      shuffledQuestions[currentQuestionIndex];

  @override
  void initState() {
    super.initState();

    shuffledQuestions = List<Question>.from(quizQuestions);
    shuffledQuestions.shuffle();

    startTimer();
  }

  void startTimer() {
    quizTimer?.cancel();

    quizTimer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }

        if (remainingSeconds > 1) {
          setState(() {
            remainingSeconds--;
          });
        } else {
          setState(() {
            remainingSeconds = 0;
          });

          timer.cancel();
          nextQuestion(timeExpired: true);
        }
      },
    );
  }

  void selectAnswer(int index) {
    setState(() {
      selectedAnswerIndex = index;
    });
  }

  Future<void> nextQuestion({bool timeExpired = false}) async {
    if (!timeExpired && selectedAnswerIndex == null) return;

    quizTimer?.cancel();

    if (selectedAnswerIndex != null &&
        selectedAnswerIndex == currentQuestion.correctAnswerIndex) {
      score++;
    }

    if (currentQuestionIndex < shuffledQuestions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        selectedAnswerIndex = null;
        remainingSeconds = 20;
      });

      startTimer();
    } else {
      final prefs = await SharedPreferences.getInstance();

      final previousHighScore =
          prefs.getInt('highScore') ?? 0;

      if (score > previousHighScore) {
        await prefs.setInt('highScore', score);
      }

      final highScore =
          score > previousHighScore ? score : previousHighScore;

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(
            score: score,
            totalQuestions: shuffledQuestions.length,
            highScore: highScore,
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    quizTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final question = currentQuestion;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Programming Quiz'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Question ${currentQuestionIndex + 1} / ${shuffledQuestions.length}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    question.difficulty,
                    style: const TextStyle(
                      color: Colors.deepPurpleAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              LinearProgressIndicator(
                value: (currentQuestionIndex + 1) /
                    shuffledQuestions.length,
                minHeight: 8,
                borderRadius: BorderRadius.circular(10),
                backgroundColor: Colors.white12,
                color: Colors.deepPurpleAccent,
              ),

              const SizedBox(height: 20),

             Center(
  child: Text(
    'Time left: $remainingSeconds seconds',
    style: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: remainingSeconds <= 5
          ? Colors.redAccent
          : Colors.amber,
    
      ),
     ),
    ),

    const SizedBox(height: 20),

      Text(
     question.questionText,
      style: const TextStyle(
     fontSize: 23,
      fontWeight: FontWeight.bold,
         ),
       ),

              const SizedBox(height: 25),

      ...List.generate(
                     question.options.length,
   (index) {
      final isSelected =
                         selectedAnswerIndex == index;
              return GestureDetector(
          onTap: () => selectAnswer(index),
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: isSelected
    ? Theme.of(context).colorScheme.primaryContainer
    : Theme.of(context).colorScheme.surfaceContainer,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isSelected
                              ? Colors.deepPurpleAccent
                              : Colors.white12,
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              question.options[index],
                             style: TextStyle(
  fontSize: 16,
  color: Theme.of(context).colorScheme.onSurface,
),
                            ),
                          ),
                          if (isSelected)
                            const Icon(
                              Icons.check_circle,
                              color: Colors.deepPurpleAccent,
                            ),
                        ],
              ),
             ),
              );
          },
        ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: selectedAnswerIndex == null
                      ? null
                      : () => nextQuestion(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurpleAccent,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.white12,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    currentQuestionIndex == shuffledQuestions.length - 1
                        ? 'Finish Quiz'
                        : 'Next Question',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// RESULTS SCREEN


class ResultScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final int highScore;

  const ResultScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.highScore,
  });

  @override
  Widget build(BuildContext context) {
    final incorrect = totalQuestions - score;

    final percentage = totalQuestions == 0
        ? 0
        : (score / totalQuestions * 100).round();

    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Results'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.emoji_events,
                  color: Colors.amber,
                  size: 85,
                ),

                const SizedBox(height: 20),

                Text(
                  'Quiz Completed!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  'Highest Score: $highScore / $totalQuestions',
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.amber,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                Text(
                  '$percentage% Score',
                  style: TextStyle(
                    fontSize: 22,
                    color: colors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                Row(
                  children: [
                    Expanded(
                      child: _resultCard(
                        context,
                        'Total',
                        totalQuestions.toString(),
                        Colors.blue,
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: _resultCard(
                        context,
                        'Correct',
                        score.toString(),
                        Colors.green,
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: _resultCard(
                        context,
                        'Incorrect',
                        incorrect.toString(),
                        Colors.red,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 35),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.popUntil(
                        context,
                        (route) => route.isFirst,
                      );
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors.primary,
                      foregroundColor: colors.onPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),

                    child: const Text(
                      'Restart Quiz',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _resultCard(
    BuildContext context,
    String title,
    String value,
    Color color,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 18,
        horizontal: 8,
      ),

      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Theme.of(context).dividerColor,
        ),
      ),

      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: colors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
