import 'package:flutter/material.dart';
import 'dart:math';

class NumbergeneratorPage extends StatefulWidget {
  const NumbergeneratorPage({super.key});

  @override
  State<NumbergeneratorPage> createState() => _NumbergeneratorPageState();
}

class _NumbergeneratorPageState extends State<NumbergeneratorPage> {
  final Random random = Random();

  int number1 = 0;
  int number2 = 0;

  int correct = 0;
  int incorrect = 0;

  int rounds = 0;
  int totalRounds = 10;

  bool gameOver = false;

  // Generate random numbers
  void generateNumbers() {
    number1 = random.nextInt(100) + 1;
    number2 = random.nextInt(100) + 1;

    while (number1 == number2) {
      number2 = random.nextInt(100) + 1;
    }
  }

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  // Check answer
  void checkAnswer(bool firstButton) {
    if (gameOver) return;

    setState(() {
      rounds++;

      if ((firstButton && number1 > number2) ||
          (!firstButton && number2 > number1)) {
        correct++;
      } else {
        incorrect++;
      }

      if (rounds == totalRounds) {
        gameOver = true;
      } else {
        generateNumbers();
      }
    });
  }

  // Reset game
  void retryGame() {
    setState(() {
      correct = 0;
      incorrect = 0;
      rounds = 0;
      gameOver = false;
      generateNumbers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo[100],
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          width: double.infinity,
          height: 600,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.indigoAccent[100],
            border: Border.all(color: Colors.black, width: 2),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const Text(
                "Number Generator",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 40),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Round: $rounds / $totalRounds",
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    height: 150,
                    width: 150,
                    child: ElevatedButton(
                      onPressed: gameOver ? null : () => checkAnswer(true),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        side: const BorderSide(color: Colors.black),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        "$number1",
                        style: const TextStyle(fontSize: 25),
                      ),
                    ),
                  ),

                  SizedBox(
                    height: 150,
                    width: 150,
                    child: ElevatedButton(
                      onPressed: gameOver ? null : () => checkAnswer(false),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        side: const BorderSide(color: Colors.black),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        "$number2",
                        style: const TextStyle(fontSize: 25),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              const Text(
                "Result",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 15),

              Text("Correct : $correct", style: const TextStyle(fontSize: 18)),

              const SizedBox(height: 10),

              Text("Incorrect : $incorrect", style: const TextStyle(fontSize: 18)),

              const SizedBox(height: 10),

              if (gameOver)
                Text(
                  correct > 5
                      ? "You Win!"
                      : correct == 5
                          ? "Its a Draw!"
                          : "You Lose!",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              const SizedBox(height: 15),

              if (gameOver)
                ElevatedButton(
                  onPressed: retryGame,
                  child: const Text("Reset"),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
