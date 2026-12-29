import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: MainPage()));
}

class MainPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              // child: Text("Player B", textAlign: TextAlign.center),
              alignment: (Alignment.topCenter),
              color: Colors.blueAccent,
              height: MediaQuery.of(context).size.height / 2,
              width: double.infinity,
            ),
          ),

          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              // alignment: (Alignment.bottomCenter),
              color: Colors.orangeAccent,
              height: MediaQuery.of(context).size.height / 2,
              width: double.infinity,
            ),
          ),

          Center(
            child: MaterialButton(
              height: 150,
              minWidth: 150,
              shape: CircleBorder(),
              color: Colors.yellowAccent,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => GamePage()),
                );
              },
              child: Text("START"),
            ),
          ),
        ],
      ),
    );
  }
}

class GamePage extends StatefulWidget {
  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  double blueCardHeight = 0;
  double orangeCardHeight = 0;
  int playerAScore = 0;
  int playerBScore = 0;
  bool initialized = false;
  @override
  Widget build(BuildContext context) {
    if (initialized == false) {
      blueCardHeight = MediaQuery.of(context).size.height / 2;
      orangeCardHeight = MediaQuery.of(context).size.height / 2;
      initialized = true;
    }
    return Scaffold(
      body: Column(
        children: [
          MaterialButton(
            onPressed: () {
              print(blueCardHeight);
              setState(() {
                blueCardHeight = blueCardHeight + 20;
                orangeCardHeight = orangeCardHeight - 20;
                playerBScore = playerBScore + 5;
              });
              double maxHeight = MediaQuery.of(context).size.height - 60;
              print(blueCardHeight);
              print(maxHeight);
              if (blueCardHeight > maxHeight) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ResultPage(playerBScore, "b"),
                  ),
                );
              }
            },
            padding: EdgeInsets.zero,
            child: Container(
              width: double.infinity,
              height: blueCardHeight,
              color: Colors.blueAccent,
              alignment: Alignment.topLeft,
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Player B",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    playerBScore.toString(),
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          MaterialButton(
            onPressed: () {
              setState(() {
                orangeCardHeight = orangeCardHeight + 20;
                blueCardHeight = blueCardHeight - 20;
                playerAScore = playerAScore + 5;
              });
              double screenHeight = MediaQuery.of(context).size.height;
              double maxHeight = MediaQuery.of(context).size.height - 20;
              print(screenHeight);
              print(maxHeight);
              if (orangeCardHeight > maxHeight) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ResultPage(playerAScore, "a"),
                  ),
                );
              }
            },
            padding: EdgeInsets.zero,
            child: Container(
              width: double.infinity,
              height: orangeCardHeight,
              color: Colors.orangeAccent,
              alignment: Alignment.bottomLeft,
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Player A",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    playerAScore.toString(),
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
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

class ResultPage extends StatelessWidget {
  int Score = 0;
  String player = "";
  ResultPage(this.Score, this.player);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: player == "a" ? Colors.orangeAccent : Colors.blueAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              Score.toString(),
              style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
            ),
            Text(
              player == "a" ? "Player B Won" : "Player B Won",
              style: TextStyle(fontSize: 35),
            ),
            MaterialButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              color: Colors.white,
              child: Text("Restart Game"),
            ),
          ],
        ),
      ),
    );
  }
}
