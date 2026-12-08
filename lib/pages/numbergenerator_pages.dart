import 'package:flutter/material.dart';
import 'dart:math';
import '../widgets/number_button_widget.dart';

class NumberGeneratorGamePages extends StatefulWidget {
  const NumberGeneratorGamePages({super.key});

  @override
  State<NumberGeneratorGamePages> createState() =>
      _NumberGeneratorGamePagesState();
}

class _NumberGeneratorGamePagesState
    extends State<NumberGeneratorGamePages> {
  final Random random = Random();

  Set<int> usedNumbers = {};

  int number1 = 0;
  int number2 = 0;
  int correct = 0;
  int incorrect = 0;
  int round = 1;

  bool gameOver = false;

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  int getRandomNumber() {
    int number;

    do {
      number = random.nextInt(100) + 1;
    } while (usedNumbers.contains(number));

    usedNumbers.add(number);
    return number;
  }

  void generateNumbers() {
    number1 = getRandomNumber();
    number2 = getRandomNumber();
  }

  void checkAnswer(int selectedNumber) {
    if (gameOver) return;

    setState(() {
      if (selectedNumber == max(number1, number2)) {
        correct++;
      } else {
        incorrect++;
      }

      if (round == 10) {
        gameOver = true;
      } else {
        round++;
        generateNumbers();
      }
    });
  }

  void restartGame() {
    setState(() {
      usedNumbers.clear();
      correct = 0;
      incorrect = 0;
      round = 1;
      gameOver = false;

      generateNumbers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1EEFA),

      appBar: AppBar(
        backgroundColor: const Color(0xFF45316E),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Number Generator Game",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Pick The Highest Number",
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF45316E),
                ),
              ),

              const SizedBox(height: 12),

              Text(
                gameOver ? "Game Completed" : "Round $round of 10",
                style: const TextStyle(
                  fontSize: 17,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                   NumberButtonWidget(
                    number: number1,
                    onPressed: () => checkAnswer(number1),
                  ),

                  NumberButtonWidget(
                    number: number2,
                    onPressed: () => checkAnswer(number2),
                  ),
                ],
              ),

              const SizedBox(height: 35),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          "Correct",
                          style: TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "$correct",
                          style: const TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          "Incorrect",
                          style: TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "$incorrect",
                          style: const TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              if (gameOver) ...[
                const SizedBox(height: 30),

                Text(
                  correct >= 6 ? "You Won!" : "You Lose!",
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF45316E),
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "Your Score: $correct / 10",
                  style: const TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: restartGame,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF45316E),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 35,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Play Again",
                    style: TextStyle(fontSize: 17),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}