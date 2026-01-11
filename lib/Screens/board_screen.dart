import 'dart:async';

import 'package:flutter/material.dart';
import 'package:tic_tac/widgets/board_btn.dart';

class BoardScreen extends StatefulWidget {
  static const String routeName = 'board';

  const BoardScreen({super.key});

  @override
  State<BoardScreen> createState() => _BoardScreenState();
}

class _BoardScreenState extends State<BoardScreen> {
  int player1Score = 0;

  int player2Score = 0;

  String message = "Player 1’s Turn";

  List<String> board = ["", "", "", "", "", "", "", "", ""];

  late String selectedPlayer1;
  late String selectedPlayer2;

  @override
  Widget build(BuildContext context) {
    selectedPlayer1 = ModalRoute.of(context)!.settings.arguments as String;

    if (selectedPlayer1 == 'o') {
      selectedPlayer2 = 'x';
    } else {
      selectedPlayer2 = 'o';
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xff00D2FF), Color(0xff3A7BD5)],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadiusGeometry.circular(44),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                        children: [
                          Text(
                            'Player1',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 25,
                            ),
                          ),
                          Text(
                            player1Score.toString(),
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 25,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Text(
                            'Player2',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 25,
                            ),
                          ),
                          Text(
                            player2Score.toString(),
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 25,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 32),
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 24),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 22, horizontal: 13),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(44),
                      color: Colors.white,
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              BoardBtn(
                                title: board[0],
                                onBoardClicked: onPlay,
                                index: 0,
                              ),
                              VerticalDivider(color: Colors.black),
                              BoardBtn(
                                title: board[1],
                                onBoardClicked: onPlay,
                                index: 1,
                              ),
                              VerticalDivider(color: Colors.black),
                              BoardBtn(
                                title: board[2],
                                onBoardClicked: onPlay,
                                index: 2,
                              ),
                            ],
                          ),
                        ),
                        Divider(color: Colors.black, height: 0),
                        Expanded(
                          child: Row(
                            children: [
                              BoardBtn(
                                title: board[3],
                                onBoardClicked: onPlay,
                                index: 3,
                              ),
                              VerticalDivider(color: Colors.black),
                              BoardBtn(
                                title: board[4],
                                onBoardClicked: onPlay,
                                index: 4,
                              ),
                              VerticalDivider(color: Colors.black),
                              BoardBtn(
                                title: board[5],
                                onBoardClicked: onPlay,
                                index: 5,
                              ),
                            ],
                          ),
                        ),
                        Divider(color: Colors.black, height: 0),
                        Expanded(
                          child: Row(
                            children: [
                              BoardBtn(
                                title: board[6],
                                onBoardClicked: onPlay,
                                index: 6,
                              ),
                              VerticalDivider(color: Colors.black),
                              BoardBtn(
                                title: board[7],
                                onBoardClicked: onPlay,
                                index: 7,
                              ),
                              VerticalDivider(color: Colors.black),
                              BoardBtn(
                                title: board[8],
                                onBoardClicked: onPlay,
                                index: 8,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  int counter = 1;

  void onPlay(int index) {

    setState(() {
      if(board[index].isEmpty){
        if(counter.isOdd){
          board[index] = selectedPlayer1;
          message = 'Player 2’s Turn';
        }
        else{
          board[index] = selectedPlayer2;
          message = 'Player 1’s Turn';
        }
      }

      if(checkWinner(selectedPlayer1)){
        setState(() {
          player1Score+= 10;
          message = 'Player 1 won';
          resetGame();
        });
      }
      else if(checkWinner(selectedPlayer2)){
        setState(() {
          message = 'Player 2 won';
          player2Score+= 10;
          resetGame();
        });
      }
      else if(counter == 9){
        message = 'Draw';
        resetGame();
      }
      else{
        counter++;
      }
    });
  }

  void resetGame(){
    Timer(Duration(seconds: 2), (){
      setState(() {
        board = ["", "", "", "", "", "", "", "", ""];
        message = 'Player 1’s Turn';
        counter = 1;
      });
    });

  }

  bool checkWinner(String player){
    for(int i = 0 ; i < 3 ; i++){

      if(board[i] == player && board[i + 3] == player && board[i + 6] == player){
        return true;
      }
    }

    for(int i = 0 ; i <= 6 ; i+=3){

      if(board[i] == player && board[i + 1] == player && board[i + 2] == player){
        return true;
      }
    }

    if(board[0] == player && board[4] == player && board[8] == player){
      return true;
    }

    if(board[2] == player && board[4] == player && board[6] == player){
      return true;
    }

    return false;
  }
}
