
import 'package:commander_time/widgets/player_square.dart';
import 'package:flutter/material.dart';

class BoardView extends StatelessWidget {
  const BoardView({super.key, required this.squares});

  final List<PlayerSquare> squares;

  List<List<Widget>> get rows {
    if (squares.length == 2) return [[Expanded(child: squares[0])], [Expanded(child: squares[1])]];

    final rows = <List<Widget>>[];
    for (final (i, square) in squares.indexed) {
      i.isEven ? rows.add([Expanded(child: square)]) : rows.last.add(Expanded(child: square));
    }
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
        children: rows
            .map((row) => Expanded(
                  flex: row.length == 1 ? 2 : 3,
                  child: Row(children: row),
                ))
            .toList(),
      );
  }
}