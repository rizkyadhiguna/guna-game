import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

enum Difficulty { easy, medium, hard }

class GameController {
  final TickerProvider tickerProvider;
  final VoidCallback onUpdate;

  int score = 0;
  int comboCount = 0;
  int countdown = 30;
  bool isRunning = false;
  Offset dotPosition = Offset.zero;
  DateTime? lastTapTime;
  Timer? _timer;
  final Random _random = Random();

  late AnimationController dotAnimationController;
  late Animation<double> dotScale;

  double dotSize = 50;
  double spawnAreaFactor = 0.6;
  List<Offset> particles = [];

  GameController({required this.tickerProvider, required this.onUpdate}) {
    dotAnimationController = AnimationController(
      vsync: tickerProvider,
      duration: const Duration(milliseconds: 300),
    );
    dotScale = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(dotAnimationController);
  }

  void startGame(String difficultyLabel) {
    score = 0;
    comboCount = 0;
    isRunning = true;
    particles.clear();

    switch (difficultyLabel) {
      case 'Easy':
        countdown = 40;
        dotSize = 60;
        spawnAreaFactor = 0.7;
        break;
      case 'Medium':
        countdown = 30;
        dotSize = 50;
        spawnAreaFactor = 0.6;
        break;
      case 'Hard':
        countdown = 20;
        dotSize = 40;
        spawnAreaFactor = 0.5;
        break;
    }

    _startCountdown();
    _spawnDot();
    onUpdate();
  }

  void _startCountdown() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown > 0) {
        countdown--;
      } else {
        isRunning = false;
        particles.clear();
        _timer?.cancel();
      }
      onUpdate();
    });
  }

  void _spawnDot() {
    final screenSize =
        WidgetsBinding.instance.platformDispatcher.views.first.physicalSize /
        WidgetsBinding.instance.platformDispatcher.views.first.devicePixelRatio;
    final spawnWidth = screenSize.width * spawnAreaFactor;
    final spawnHeight = screenSize.height * spawnAreaFactor;
    final offsetX = (screenSize.width - spawnWidth) / 2;
    final offsetY = (screenSize.height - spawnHeight) / 2;

    dotPosition = Offset(
      offsetX + _random.nextDouble() * spawnWidth,
      offsetY + _random.nextDouble() * spawnHeight,
    );

    dotAnimationController.forward(from: 0.0);
    onUpdate();
  }

  void handleTap() {
    final now = DateTime.now();
    if (lastTapTime != null &&
        now.difference(lastTapTime!).inMilliseconds < 1000) {
      comboCount++;
    } else {
      comboCount = 1;
    }
    lastTapTime = now;
    score += comboCount;

    final particle = dotPosition;
    particles.add(particle);
    Timer(const Duration(seconds: 2), () {
      particles.remove(particle);
      onUpdate();
    });

    _spawnDot();
  }

  void dispose() {
    _timer?.cancel();
    dotAnimationController.dispose();
  }
}
