import 'package:flutter/material.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final List<Map<String, dynamic>> questions = [
    {
      'question': 'Is a tomato technically a fruit? 🍅',
      'answer': true,
      'explanation':
      'Yes! Botanically, tomatoes are fruits because they develop from a flower and contain seeds.',
    },
    {
      'question': 'Can an octopus have three hearts? 🐙',
      'answer': true,
      'explanation':
      'Yes! An octopus has three hearts, and two of them help move blood through its gills.',
    },
    {
      'question': 'Is a banana technically a berry? 🍌',
      'answer': true,
      'explanation':
      'Surprisingly, yes! Botanically, bananas meet the definition of a berry.',
    },
    {
      'question': 'Can humans breathe and swallow at the same time? 😮',
      'answer': false,
      'explanation':
      'No! Your airway closes while swallowing to help prevent food from entering your lungs.',
    },
    {
      'question': 'Is the Eiffel Tower slightly taller in summer? 🗼',
      'answer': true,
      'explanation':
      'Yes! Heat causes the metal to expand, making the tower slightly taller.',
    },
    {
      'question': 'Does a day on Venus last longer than a year on Venus? 🪐',
      'answer': true,
      'explanation':
      'Yes! Venus takes about 243 Earth days to rotate once, but only about 225 Earth days to orbit the Sun.',
    },
    {
      'question': 'Can honey stay edible for thousands of years? 🍯',
      'answer': true,
      'explanation':
      'Yes! Properly stored honey can remain edible for an extremely long time because of its low moisture and acidic nature.',
    },
    {
      'question': 'Is lightning hotter than the surface of the Sun? ⚡',
      'answer': true,
      'explanation':
      'Yes! The air around a lightning bolt can briefly reach temperatures hotter than the Sun’s surface.',
    },
  ];

  int currentQuestion = 0;
  int score = 0;
  bool? selectedAnswer;
  final List<bool?> results = [];

  void checkAnswer(bool answer) {
    if (selectedAnswer != null) return;

    setState(() {
      selectedAnswer = answer;

      bool correct = answer == questions[currentQuestion]['answer'];

      results.add(correct);

      if (correct) {
        score++;
      }
    });
  }

  void nextQuestion() {
    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedAnswer = null;
      });
    } else {
      showResult();
    }
  }

  void showResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFFFFFCF7),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          title: const Text(
            'Quiz Complete! 🎉',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF4F426F),
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.emoji_events_outlined,
                size: 55,
                color: Color(0xFFE4A06A),
              ),
              const SizedBox(height: 15),
              Text(
                '$score / ${questions.length}',
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF292536),
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'Great job! Keep learning 🌱',
                style: TextStyle(color: Colors.black54),
              ),
            ],
          ),
          actions: [
            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  setState(() {
                    currentQuestion = 0;
                    score = 0;
                    selectedAnswer = null;
                    results.clear();
                  });
                },
                child: const Text(
                  'PLAY AGAIN',
                  style: TextStyle(
                    color: Color(0xFF4F426F),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestion];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F1),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'KNOWMORE',
                style: TextStyle(
                  color: Color(0xFF4F426F),
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Learn something new 🌱',
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 25),

              Row(
                children: List.generate(
                  questions.length,
                      (index) {
                    final result =
                    index < results.length ? results[index] : null;

                    return Expanded(
                      child: Container(
                        height: 7,
                        margin: const EdgeInsets.only(right: 5),
                        decoration: BoxDecoration(
                          color: result == null
                              ? const Color(0xFFE2DDE9)
                              : result
                              ? const Color(0xFF7BA88D)
                              : const Color(0xFFD98282),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 25),

              Text(
                'QUESTION ${currentQuestion + 1} OF ${questions.length}',
                style: const TextStyle(
                  color: Color(0xFF4F426F),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),

              const SizedBox(height: 12),

              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const CircleAvatar(
                              radius: 30,
                              backgroundColor: Color(0xFFE8E2F3),
                              child: Icon(
                                Icons.lightbulb_outline,
                                color: Color(0xFF4F426F),
                                size: 30,
                              ),
                            ),
                            const SizedBox(height: 25),
                            Text(
                              question['question'],
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 23,
                                height: 1.4,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF292536),
                              ),
                            ),
                            const SizedBox(height: 15),
                            if (selectedAnswer != null)
                              Text(
                                selectedAnswer ==
                                    question['answer']
                                    ? '✓ Correct!'
                                    : '✕ Not quite!',
                                style: TextStyle(
                                  color: selectedAnswer ==
                                      question['answer']
                                      ? const Color(0xFF6D9D80)
                                      : const Color(0xFFD27676),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    if (selectedAnswer != null)
                      Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8E2F3),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.info_outline,
                              color: Color(0xFF4F426F),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                question['explanation'],
                                style: const TextStyle(
                                  color: Color(0xFF4F426F),
                                  height: 1.4,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                    const SizedBox(height: 18),

                    Row(
                      children: [
                        Expanded(
                          child: answerButton(
                            text: 'YES',
                            icon: Icons.check,
                            value: true,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: answerButton(
                            text: 'NO',
                            icon: Icons.close,
                            value: false,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed:
                        selectedAnswer == null ? null : nextQuestion,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF4F426F),
                          foregroundColor: Colors.white,
                          disabledBackgroundColor:
                          const Color(0xFFD8D4DC),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(17),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          currentQuestion == questions.length - 1
                              ? 'SEE RESULT'
                              : 'NEXT QUESTION →',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget answerButton({
    required String text,
    required IconData icon,
    required bool value,
  }) {
    final selected = selectedAnswer == value;
    final correct = value == questions[currentQuestion]['answer'];

    Color background = Colors.white;
    Color foreground = const Color(0xFF4F426F);

    if (selectedAnswer != null) {
      if (selected && correct) {
        background = const Color(0xFFDDEDE3);
        foreground = const Color(0xFF5E8F70);
      } else if (selected && !correct) {
        background = const Color(0xFFF4DDDD);
        foreground = const Color(0xFFC56E6E);
      }
    }

    return SizedBox(
      height: 58,
      child: OutlinedButton.icon(
        onPressed: () => checkAnswer(value),
        icon: Icon(icon),
        label: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        style: OutlinedButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          side: BorderSide(
            color: selected
                ? foreground
                : const Color(0xFFE0DCE4),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(17),
          ),
        ),
      ),
    );
  }
}