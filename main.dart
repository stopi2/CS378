import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(GopherHuntApp());

class GopherHuntApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gopher Hunt',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: GamePage(),
    );
  }
}

class Player {
  List<int> guesses = [];
  int lastGuess = -1;

  // Async method for making the next move
  Future<int> makeMove(Set<int> allGuesses, bool focusNearby) async {
    await Future.delayed(Duration(seconds: 2)); // Simulate thinking time
    int guess = _generateGuess(allGuesses, focusNearby);
    guesses.add(guess);
    lastGuess = guess;
    return guess;
  }

  // Generate a guess with strategy
  int _generateGuess(Set<int> allGuesses, bool focusNearby) {
    Random random = Random();

    // Focus on nearby cells if strategy is enabled
    if (focusNearby && lastGuess != -1) {
      List<int> nearbyCells = _getNearbyCells(lastGuess);
      for (int cell in nearbyCells) {
        if (!allGuesses.contains(cell)) {
          return cell;
        }
      }
    }

    // Otherwise, generate a random guess
    int guess;
    do {
      guess = random.nextInt(100); // Random guess between 0 and 99
    } while (allGuesses.contains(guess));
    return guess;
  }

  // Get nearby cells for strategic guessing
  List<int> _getNearbyCells(int current) {
    int gridSize = 10;
    int row = current ~/ gridSize;
    int col = current % gridSize;

    return [
      if (row > 0 && col > 0) (row - 1) * gridSize + (col - 1),
      if (row > 0) (row - 1) * gridSize + col,
      if (row > 0 && col < gridSize - 1)
        (row - 1) * gridSize + (col + 1),
      if (col > 0) row * gridSize + (col - 1),
      if (col < gridSize - 1) row * gridSize + (col + 1),
      if (row < gridSize - 1 && col > 0)
        (row + 1) * gridSize + (col - 1),
      if (row < gridSize - 1) (row + 1) * gridSize + col,
      if (row < gridSize - 1 && col < gridSize - 1)
        (row + 1) * gridSize + (col + 1),
    ];
  }

  // Reset the player's state
  void reset() {
    guesses.clear();
    lastGuess = -1;
  }
}

class GamePage extends StatefulWidget {
  @override
  _GamePageState createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  static const int gridSize = 10;
  late Player player1;
  late Player player2;
  late Set<int> allGuesses; // Set of all guesses made by both players
  late int gopherLocation;
  bool isGameRunning = false;
  String winner = '';
  int currentPlayer = 1; // 1 for Player 1, 2 for Player 2
  String currentStatus = "Press 'Start Game' to begin";

  @override
  void initState() {
    super.initState();
    player1 = Player();
    player2 = Player();
    allGuesses = Set<int>();
    _resetGame();
  }

  void _resetGame() {
    setState(() {
      player1.reset();
      player2.reset();
      allGuesses.clear();
      gopherLocation = Random().nextInt(100); // Random location for the gopher
      winner = '';
      isGameRunning = false;
      currentPlayer = 1;
      currentStatus = "Press 'Start Game' to begin";
    });
  }

  // Start the game
  void startGame() {
    setState(() {
      _resetGame();
      isGameRunning = true;
      currentStatus = "Player $currentPlayer's turn";
    });
    _playGame();
  }

  // Stop the game
  void stopGame() {
    setState(() {
      isGameRunning = false;
      currentStatus = "Game stopped. Press 'Start Game' to play again.";
    });
  }

  // Exit the app
  void exitGame() {
    SystemNavigator.pop();
  }

  // Handle the game logic for player turns
  Future<void> _playGame() async {
    while (isGameRunning) {
      Player currentPlayerInstance =
      currentPlayer == 1 ? player1 : player2;

      // Determine if the player should focus on nearby cells
      bool focusNearby = _isNearMiss(currentPlayerInstance.lastGuess);

      // Get the player's move
      int guess = await currentPlayerInstance.makeMove(allGuesses, focusNearby);

      setState(() {
        allGuesses.add(guess);
      });

      // Provide feedback based on the guess
      if (guess == gopherLocation) {
        setState(() {
          winner = currentPlayer == 1 ? 'Player 1' : 'Player 2';
          isGameRunning = false;
          currentStatus = "$winner found the gopher! Game over.";
        });
        break;
      } else if (_isNearMiss(guess)) {
        setState(() {
          currentStatus = "Player $currentPlayer: Near miss!";
        });
      } else {
        setState(() {
          currentStatus = "Player $currentPlayer: Complete miss.";
        });
      }

      // Switch turns
      setState(() {
        currentPlayer = currentPlayer == 1 ? 2 : 1;
        if (isGameRunning) {
          currentStatus = "Player $currentPlayer's turn";
        }
      });
    }
  }

  // Helper function to check if the guess is a near miss
  bool _isNearMiss(int guess) {
    int row = guess ~/ gridSize;
    int col = guess % gridSize;
    List<int> nearbyCells = [
      if (row > 0 && col > 0) (row - 1) * gridSize + (col - 1),
      if (row > 0) (row - 1) * gridSize + col,
      if (row > 0 && col < gridSize - 1)
        (row - 1) * gridSize + (col + 1),
      if (col > 0) row * gridSize + (col - 1),
      if (col < gridSize - 1) row * gridSize + (col + 1),
      if (row < gridSize - 1 && col > 0)
        (row + 1) * gridSize + (col - 1),
      if (row < gridSize - 1) (row + 1) * gridSize + col,
      if (row < gridSize - 1 && col < gridSize - 1)
        (row + 1) * gridSize + (col + 1),
    ];
    return nearbyCells.contains(gopherLocation);
  }

  // Function to display the 10x10 grid
  Widget _buildGrid(List<int> guesses, Color playerColor) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: gridSize,
        crossAxisSpacing: 2.0,
        mainAxisSpacing: 2.0,
      ),
      itemCount: gridSize * gridSize,
      itemBuilder: (context, index) {
        Color cellColor = Colors.white;
        int guessNumber = guesses.indexOf(index) + 1;

        // Determine the color of the cell
        if (guesses.contains(index)) {
          if (index == gopherLocation) {
            cellColor = Colors.red; // Correct guess (gopher)
          } else if (_isNearMiss(index)) {
            cellColor = playerColor.withOpacity(0.6); // Near miss
          } else {
            cellColor = playerColor.withOpacity(0.3); // Complete miss
          }
        }

        return Container(
          decoration: BoxDecoration(
            color: cellColor,
            borderRadius: BorderRadius.circular(4.0),
          ),
          child: Center(
            child: Text(
              guessNumber > 0 ? '$guessNumber' : '',
              style: TextStyle(color: Colors.black),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gopher Hunt'),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue[100]!, Colors.blue[300]!],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: isGameRunning ? null : startGame,
                    child: Text('Start Game'),
                  ),
                  ElevatedButton(
                    onPressed: isGameRunning ? stopGame : null,
                    child: Text('Stop Game'),
                  ),
                  ElevatedButton(
                    onPressed: exitGame,
                    child: Text('Exit'),
                  ),
                ],
              ),
              SizedBox(height: 20),
              // Show Player 1's grid
              Text("Player 1's Grid", style: TextStyle(fontSize: 18)),
              Container(
                height: 200,
                child: _buildGrid(player1.guesses, Colors.blue),
              ),
              SizedBox(height: 20),
              // Show Player 2's grid
              Text("Player 2's Grid", style: TextStyle(fontSize: 18)),
              Container(
                height: 200,
                child: _buildGrid(player2.guesses, Colors.green),
              ),
              SizedBox(height: 20),
              // Show game status
              Text(
                currentStatus,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
