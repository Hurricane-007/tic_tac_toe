import 'dart:math';

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import '../model/game_state.dart';
import '../widgets/board_tile.dart';
import '../widgets/scoreboard.dart';

class TicTacToeScreen extends StatefulWidget {
  const TicTacToeScreen({super.key});

  @override
  State<TicTacToeScreen> createState() => _TicTacToeScreenState();
}

class _TicTacToeScreenState extends State<TicTacToeScreen> {
  final GameState _state = GameState();
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _onTap(int index) {
    if (_state.board[index].isNotEmpty || _state.winner != null) return;
    setState(() {
      _state.playMove(index);
      if (_state.winner != null) {
        _confettiController.play();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title:  Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Tic Tac Toe', style: TextStyle(fontWeight: FontWeight.bold),),
          ],
        ),
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            children: [
              Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: Text(
                    _state.winner != null
                        ? 'Player ${_state.winner} wins!'
                        : _state.draw
                            ? 'It\'s a draw'
                            : 'Current player: ${_state.currentPlayer}',
                    key: ValueKey('${_state.winner}-${_state.draw}-${_state.currentPlayer}'),
                    style: textTheme.headlineMedium?.copyWith(
                      color: _state.winner == 'X'
                          ? Theme.of(context).colorScheme.primary
                          : _state.winner == 'O'
                              ? Theme.of(context).colorScheme.tertiary
                              : Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              AspectRatio(
                aspectRatio: 1,
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
                  itemCount: 9,
                  itemBuilder: (context, index) => BoardTile(value: _state.board[index], onTap: () => _onTap(index)),
                ),
              ),
              const SizedBox(height: 16),
              Scoreboard(xWins: _state.xScore, oWins: _state.oScore, draws: _state.draws),
              const SizedBox(height: 16),
              if (_state.winner != null || _state.draw)
                FilledButton.icon(
                  onPressed: () => setState(_state.resetBoard),
                  icon: const Icon(Icons.replay),
                  label: const Text('Play again'),
                ),
            ],
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: pi / 2,
              emissionFrequency: 0.05,
              numberOfParticles: 28,
              maxBlastForce: 20,
              minBlastForce: 5,
              shouldLoop: false,
              colors: const [Colors.red, Colors.blue, Colors.green, Colors.orange, Colors.purple],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => setState(_state.resetBoard),
                  icon: const Icon(Icons.grid_3x3),
                  label: const Text('Clear board'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => setState(_state.resetScores),
                  icon: const Icon(Icons.delete_forever),
                  label: const Text('Reset scores'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


