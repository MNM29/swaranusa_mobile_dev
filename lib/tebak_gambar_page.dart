import 'package:flutter/material.dart';
import 'dart:async';
import 'mode_page.dart';

class TebakGambarPage extends StatefulWidget {
  const TebakGambarPage({super.key});

  @override
  State<TebakGambarPage> createState() => _TebakGambarPageState();
}

class _TebakGambarPageState extends State<TebakGambarPage> {
  int _currentQuestion = 1;
  final int _totalQuestions = 10;
  int _timeRemaining = 45;
  Timer? _timer;
  String? _selectedAnswer;
  bool _isAnswered = false;

  final List<QuizQuestion> _questions = [
    QuizQuestion(
      imagePath: 'assets/gambar_tifa.png',
      correctAnswer: 'Tifa',
      options: ['Tifa', 'Kolintang', 'Gamelan', 'Angklung'],
    ),
    QuizQuestion(
      imagePath: 'assets/gambar_gamelan.png',
      correctAnswer: 'Gamelan',
      options: ['Sasando', 'Tifa', 'Angklung', 'Gamelan'],
    ),
    QuizQuestion(
      imagePath: 'assets/gambar_kolintang.png',
      correctAnswer: 'Kolintang',
      options: ['Tifa', 'Kolintang', 'Gamelan', 'Angklung'],
    ),
    QuizQuestion(
      imagePath: 'assets/gambar_gambus.png',
      correctAnswer: 'Gambus',
      options: ['Tifa', 'Gendang', 'Sape', 'Gambus'],
    ),
    QuizQuestion(
      imagePath: 'assets/gambar_sasando.png',
      correctAnswer: 'Sasando',
      options: ['Gamelan', 'Sape', 'Gamelan', 'Sasando'],
    ),
    QuizQuestion(
      imagePath: 'assets/gambar_rebab.png',
      correctAnswer: 'Rebab',
      options: ['Rebab', 'Angklung', 'Gamelan', 'Kolintang'],
    ),
    QuizQuestion(
      imagePath: 'assets/gambar_angklung.png',
      correctAnswer: 'Angklung',
      options: ['Gendang', 'Sape', 'Kolintang', 'Angklung'],
    ),
    QuizQuestion(
      imagePath: 'assets/gambar_gendang.png',
      correctAnswer: 'Gendang',
      options: ['Kolintang', 'Sape', 'Gendang', 'Gambus'],
    ),
    QuizQuestion(
      imagePath: 'assets/gambar_sape.png',
      correctAnswer: 'Sape',
      options: ['Sape', 'Kolintang', 'Gamelan', 'Angklung'],
    ),
    QuizQuestion(
      imagePath: 'assets/gambar_kecapi.png',
      correctAnswer: 'Kecapi',
      options: ['Gendang', 'Tifa', 'Kecapi', 'Rebab'],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeRemaining > 0) {
        setState(() {
          _timeRemaining--;
        });
      } else {
        _timer?.cancel();
        _showTimeUpDialog();
      }
    });
  }

  void _showTimeUpDialog() {
    // Waktu habis
  }

  void _selectAnswer(String answer) {
    if (!_isAnswered) {
      setState(() {
        _selectedAnswer = answer;
        _isAnswered = true;
      });

      final isCorrect =
          answer == _questions[_currentQuestion - 1].correctAnswer;

      // Delay sebelum pindah ke soal berikutnya
      Future.delayed(Duration(seconds: isCorrect ? 1 : 2), () {
        if (_currentQuestion < _totalQuestions) {
          setState(() {
            _currentQuestion++;
            _selectedAnswer = null;
            _isAnswered = false;
            _timeRemaining = 45;
          });
        } else {
          // Quiz selesai
          Navigator.pop(context);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentQuiz = _questions[_currentQuestion - 1];

    return Scaffold(
      backgroundColor: const Color(0xFF110E33),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildProgressBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const SizedBox(height: 30),
                    _buildQuestionImage(currentQuiz.imagePath),
                    const SizedBox(height: 40),
                    _buildAnswerOptions(currentQuiz.options),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                PageRouteBuilder(
                  pageBuilder: (context, animation, secondaryAnimation) =>
                      const ModePage(),
                  transitionDuration: Duration.zero,
                  reverseTransitionDuration: Duration.zero,
                ),
              );
            },
            child: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
          ),
          const Text(
            'Tebak Gambar',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 28),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Text(
            '$_currentQuestion/$_totalQuestions',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Stack(
              children: [
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: const Color(0xFF3D2F1F),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                FractionallySizedBox(
                  widthFactor: _currentQuestion / _totalQuestions,
                  child: Container(
                    height: 8,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF59E0B),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: _timeRemaining <= 10
                  ? Colors.red.withValues(alpha: 0.2)
                  : const Color(0xFF241D66),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _timeRemaining <= 10
                    ? Colors.red
                    : const Color(0xFFF59E0B),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.access_time,
                  size: 16,
                  color: _timeRemaining <= 10
                      ? Colors.red
                      : const Color(0xFFF59E0B),
                ),
                const SizedBox(width: 4),
                Text(
                  '00:${_timeRemaining.toString().padLeft(2, '0')}',
                  style: TextStyle(
                    color: _timeRemaining <= 10
                        ? Colors.red
                        : const Color(0xFFF59E0B),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionImage(String imagePath) {
    return Container(
      width: 300,
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(imagePath, fit: BoxFit.cover),
      ),
    );
  }

  // ===== GANTI METHOD INI =====
  Widget _buildAnswerOptions(List<String> options) {
    final correctAnswer = _questions[_currentQuestion - 1].correctAnswer;

    // Jika sudah dijawab dan salah, hanya tampilkan jawaban benar
    if (_isAnswered && _selectedAnswer != correctAnswer) {
      return Column(
        children: [
          // Tampilkan feedback SALAH
          const Column(
            children: [
              Text(
                'SALAH!',
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Jawaban Benar:',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Hanya tampilkan jawaban benar
          _buildAnswerButton(correctAnswer),
        ],
      );
    }

    // Tampilan normal (belum dijawab atau jawaban benar)
    return Column(
      children: options.map((option) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _buildAnswerButton(option),
        );
      }).toList(),
    );
  }

  // ===== GANTI METHOD INI =====
  Widget _buildAnswerButton(String option) {
    final correctAnswer = _questions[_currentQuestion - 1].correctAnswer;
    final isCorrect = option == correctAnswer;

    // Tentukan warna button
    Color buttonColor;
    if (_isAnswered && isCorrect) {
      buttonColor = Colors.green.withValues(
        alpha: 0.2,
      ); // Hijau untuk jawaban benar
    } else {
      buttonColor = const Color(0xFF241D66); // Ungu default
    }

    return GestureDetector(
      onTap: () => _selectAnswer(option),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.circular(50),
          border: Border.all(
            color: _isAnswered && isCorrect
                ? Colors.green
                : const Color(0xFF3D3468),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              option,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Model untuk pertanyaan quiz
class QuizQuestion {
  final String imagePath;
  final String correctAnswer;
  final List<String> options;

  QuizQuestion({
    required this.imagePath,
    required this.correctAnswer,
    required this.options,
  });
}
