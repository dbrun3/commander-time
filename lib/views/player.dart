
import 'package:commander_time/widgets/player_square.dart';
import 'package:flutter/material.dart';

class PlayerView extends StatelessWidget {
  const PlayerView({super.key, required this.squares});

  final List<PlayerSquare> squares;

  @override
  Widget build(BuildContext context) {
    final players = squares.map((s) => s.player).toList();
    return ListenableBuilder(
      listenable: Listenable.merge(players),
      builder: (context, _) => squares.firstWhere(
        (s) => s.player.active,
        orElse: () => squares.first,
      ),
    );
  }
}