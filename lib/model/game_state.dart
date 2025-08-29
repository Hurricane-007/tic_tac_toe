class GameState {
  List<String> board;
  String currentPlayer;
  String? winner;
  bool draw;
  int xScore;
  int oScore;
  int draws;

  GameState({
    List<String>? board,
    this.currentPlayer = 'X',
    this.winner,
    this.draw = false,
    this.xScore = 0,
    this.oScore = 0,
    this.draws = 0,
  }) : board = board ?? List.filled(9, '');

  void resetBoard() {
    board = List.filled(9, '');
    winner = null;
    draw = false;
    currentPlayer = 'X';
  }

  void resetScores() {
    xScore = 0;
    oScore = 0;
    draws = 0;
    resetBoard();
  }

  bool checkWin(String player) {
    const winPatterns = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6]
    ];

    for (var pattern in winPatterns) {
      if (board[pattern[0]] == player &&
          board[pattern[1]] == player &&
          board[pattern[2]] == player) {
        return true;
      }
    }
    return false;
  }

  void playMove(int index) {
    if (board[index] != '' || winner != null) return;
    board[index] = currentPlayer;
    if (checkWin(currentPlayer)) {
      winner = currentPlayer;
      if (winner == 'X') {
        xScore++;
      } else {
        oScore++;
      }
    } else if (!board.contains('')) {
      draw = true;
      draws++;
    } else {
      currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
    }
  }
}


