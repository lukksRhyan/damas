import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
      
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Board(size: 8);
  }

}
  enum PieceType{
    common,
    checker
  }
  enum PieceColor{
    white,
    black
  }
class Piece{
  PieceType type = PieceType.common;
  final PieceColor color;
  int yAxisMultiplier() => color == PieceColor.white ? 1 : -1;

  Piece(this.type, this.color);

}
enum BoardBordersCell{
  whiteBorder,
  blackBorder
}
class Cell extends StatelessWidget{
  final int x;
  final int y;
  final Piece? piece;
  
  final bool isActive;
  final Function(int x, int y) onCellTap;
  
  const Cell({
    Key? key,
    required this.x,
    required this.y,
    this.piece,
    required this.onCellTap,
    required this.isActive
  }): super(key: key);

  @override
  Widget build(BuildContext context) {
    Color defaultColor = ((x+y)%2==0)? Colors.black : Colors.white;
    Color displayColor = (isActive)? Colors.blue:defaultColor;
    return GestureDetector(
      onTap: () => onCellTap(x, y),
      child: Container(
        color: displayColor,
      ),    
      );
  
  }

}
class ActiveCellPosition{
  final int x;
  final int y;
  ActiveCellPosition(this.x, this.y);

  @override
  bool operator ==(Object other) {
    return other is ActiveCellPosition && other.x == x && other.y == y;
  }

  @override

  int get hashCode => x.hashCode ^ y.hashCode;
}

class Board extends StatefulWidget{
  final int size;  

  const Board({Key? key,required this.size}):super(key: key);

  @override
  State<Board> createState() => _BoardState();  
}
class _BoardState extends State<Board> {
  ActiveCellPosition? _activeCell;

  void _handleCellTap(int x, int y){
    
    }
  @override
  Widget build(BuildContext context) {
    return Container(
            width: 500,
      height: 500,
      color: Colors.black,
      child: GridView.count(crossAxisCount: _size, children: _cells),
    );
  }
}