import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/number_button.dart';

class NumberGeneratorGame extends StatefulWidget {
  const NumberGeneratorGame({super.key});

  @override
  State<NumberGeneratorGame> createState() => _NumberGeneratorGameState();
}

class _NumberGeneratorGameState extends State<NumberGeneratorGame> {
  final Random _random = Random();

  static const int maxRounds = 10;
  static const int minNumber = 1;
  static const int maxNumber = 100;

  // Swap this if you register a custom font in pubspec.yaml (e.g., 'Orbitron' or 'SpaceGrotesk')
  static const String _titleFontFamily = 'monospace';

  static const Color _bgDark = Color(0xFF0F172A);
  static const Color _surfaceDark = Color(0xFF1E293B);
  static const Color _borderDark = Color(0xFF334155);
  static const Color _textPrimary = Color(0xFFF8FAFC);
  static const Color _textMuted = Color(0xFF94A3B8);
  static const Color _accentCyan = Color(0xFF38BDF8);

  int leftNumber = minNumber;
  int rightNumber = minNumber + 1;
  int roundsPlayed = 0;
  int correctCount = 0;
  int incorrectCount = 0;
  String lastFeedback = 'Pick the higher number ($minNumber – $maxNumber)';
  bool? lastWasCorrect;
  String finalResult = '';

  @override
  void initState() {
    super.initState();
    _generateDistinctPair();
  }

  void _generateDistinctPair() {
    final int range = maxNumber - minNumber + 1;
    final int first = _random.nextInt(range) + minNumber;
    int second = _random.nextInt(range) + minNumber;

    while (second == first) {
      second = _random.nextInt(range) + minNumber;
    }

    leftNumber = first;
    rightNumber = second;
  }

  String _computeFinalResult() {
    if (correctCount > incorrectCount) return 'You Won!';
    if (correctCount < incorrectCount) return 'You Lose!';
    return "It's a Tie!";
  }

  Color _resultColor(String result) {
    if (result == 'You Won!') return const Color(0xFF4ADE80);
    if (result == 'You Lose!') return const Color(0xFFF87171);
    return const Color.fromARGB(255, 148, 114, 26);
  }

  void _onNumberClicked(int clickedValue) {
    if (roundsPlayed >= maxRounds) return;

    final int otherValue =
        clickedValue == leftNumber ? rightNumber : leftNumber;
    final bool isHighest = clickedValue > otherValue;

    setState(() {
      roundsPlayed++;
      lastWasCorrect = isHighest;

      if (isHighest) {
        correctCount++;
        lastFeedback = 'Nice! $clickedValue is higher than $otherValue';
      } else {
        incorrectCount++;
        lastFeedback = 'Oops! $clickedValue is lower than $otherValue';
      }

      if (roundsPlayed >= maxRounds) {
        finalResult = _computeFinalResult();
      } else {
        _generateDistinctPair();
      }
    });
  }

  void _restartGame() {
    setState(() {
      roundsPlayed = 0;
      correctCount = 0;
      incorrectCount = 0;
      lastWasCorrect = null;
      lastFeedback = 'Pick the higher number ($minNumber – $maxNumber)';
      finalResult = '';
      _generateDistinctPair();
    });
  }

  Widget _scoreCard({
    required String label,
    required int count,
    required Color accentColor,
    required Color bgColor,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: accentColor.withValues(alpha: 0.45),
            width: 1.5,
          ),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: accentColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '$count',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: accentColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isGameOver = roundsPlayed >= maxRounds;
    final int currentRoundDisplay = isGameOver ? maxRounds : roundsPlayed + 1;
    final double progressValue = roundsPlayed / maxRounds;

    Color feedbackColor = _textPrimary;
    Color feedbackBg = _surfaceDark;
    Color feedbackBorder = _borderDark;
    if (lastWasCorrect == true) {
      feedbackColor = const Color(0xFF4ADE80);
      feedbackBg = const Color(0xFF052E16);
      feedbackBorder = const Color(0xFF166534);
    } else if (lastWasCorrect == false) {
      feedbackColor = const Color(0xFFF87171);
      feedbackBg = const Color(0xFF450A0A);
      feedbackBorder = const Color(0xFF991B1B);
    }

    final Color finalAccent = _resultColor(finalResult);

    return Scaffold(
      backgroundColor: _bgDark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Header & Round Progress
              Column(
                children: [
                  Text(
                    'NUMBER GENERATOR',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: _titleFontFamily,
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.8,
                      color: _accentCyan,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Round $currentRoundDisplay of $maxRounds',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: _textMuted,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: LinearProgressIndicator(
                      value: progressValue,
                      minHeight: 8,
                      backgroundColor: _surfaceDark,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        _accentCyan,
                      ),
                    ),
                  ),
                ],
              ),

              // Two Number Choice Buttons
              Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: NumberButton(
                          number: leftNumber,
                          isDisabled: isGameOver,
                          onPressed: () => _onNumberClicked(leftNumber),
                        ),
                      ),
                      const SizedBox(width: 28),
                      Expanded(
                        child: NumberButton(
                          number: rightNumber,
                          isDisabled: isGameOver,
                          onPressed: () => _onNumberClicked(rightNumber),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      color: feedbackBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: feedbackBorder),
                    ),
                    child: Text(
                      lastFeedback,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: feedbackColor,
                      ),
                    ),
                  ),
                ],
              ),

              // Scoreboard & Final Result + Full-Width Play Again
              Column(
                children: [
                  Row(
                    children: [
                      _scoreCard(
                        label: 'CORRECT',
                        count: correctCount,
                        accentColor: const Color(0xFF4ADE80),
                        bgColor: const Color(0xFF052E16),
                      ),
                      const SizedBox(width: 14),
                      _scoreCard(
                        label: 'INCORRECT',
                        count: incorrectCount,
                        accentColor: const Color(0xFFF87171),
                        bgColor: const Color(0xFF450A0A),
                      ),
                    ],
                  ),
                  if (finalResult.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: _surfaceDark,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: finalAccent,
                          width: 2,
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            finalResult,
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                              color: finalAccent,
                            ),
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: ElevatedButton(
                              onPressed: _restartGame,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _accentCyan,
                                foregroundColor: _bgDark,
                                elevation: 2,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              child: const Text(
                                'Play Again',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}