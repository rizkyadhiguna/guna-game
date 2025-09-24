import 'package:flutter/material.dart';
import 'game_controller.dart';
import 'package:guna_games/widgets/dot_widgets.dart';
import 'package:guna_games/widgets/combo_text.dart';
import 'package:guna_games/widgets/difficulity_selector.dart';
import 'package:guna_games/widgets/particle_effect.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
  late GameController _controller;
  bool _showGameOver = false;

  @override
  void initState() {
    super.initState();
    _controller = GameController(
      tickerProvider: this,
      onUpdate: () {
        setState(() {
          if (!_controller.isRunning && _controller.countdown == 0) {
            _showGameOver = true;
          }
        });
      },
    );
  }

  void _resetGame() {
    setState(() {
      _showGameOver = false;
    });
    _controller.startGame('Medium');
  }

  void _backToMenu() {
    setState(() {
      _showGameOver = false;
      _controller.isRunning = false;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aim Dots')),
      body: Stack(
        children: [
          Positioned(
            top: 20,
            left: 20,
            child: Text(
              'Score: ${_controller.score}',
              style: const TextStyle(fontSize: 24),
            ),
          ),
          Positioned(
            top: 20,
            right: 20,
            child: Text(
              'Time: ${_controller.countdown}',
              style: const TextStyle(fontSize: 24),
            ),
          ),
          if (_controller.isRunning)
            DotWidget(
              position: _controller.dotPosition,
              scale: _controller.dotScale,
              onTap: _controller.handleTap,
              size: _controller.dotSize,
            ),
          if (_controller.isRunning)
            Positioned(
              bottom: 20,
              left: 20,
              child: ComboText(comboCount: _controller.comboCount),
            ),
          ParticleEffect(positions: _controller.particles),
          if (!_controller.isRunning && !_showGameOver)
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Tap the Dot as fast as you can!',
                    style: TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 30),
                  DifficultySelector(onSelect: _controller.startGame),
                ],
              ),
            ),
          if (_showGameOver)
            Container(
              color: Colors.black.withOpacity(0.6),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Game Over!',
                      style: TextStyle(fontSize: 32, color: Colors.white),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Your Score: ${_controller.score}',
                      style: TextStyle(fontSize: 24, color: Colors.white),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _resetGame,
                      child: const Text('Play Again'),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: _backToMenu,
                      child: const Text('Back to Menu'),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
