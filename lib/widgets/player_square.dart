import 'dart:math' as math;

import 'package:commander_time/models/player.dart';
import 'package:flutter/material.dart';

class PlayerSquare extends StatefulWidget {
  final Player player;
  final Function(Player) onSelect;
  final Function(Player) onToggle;

  const PlayerSquare({super.key, required this.player, required this.onSelect, required this.onToggle});

  @override
  State<PlayerSquare> createState() => _PlayerSquareState();
}

class _PlayerSquareState extends State<PlayerSquare> {
  Offset position = Offset.zero;
  double textOpacity = 0.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final box = context.findRenderObject() as RenderBox;
      final origin = box.localToGlobal(Offset.zero);
      setState(() {
        position = origin;
        textOpacity = 1.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final fontSize = constraints.biggest.shortestSide * 0.25;
      return Material(
        color: widget.player.color,
        child: InkWell(
          onTap: () => widget.onSelect(widget.player),
          onLongPress: () => widget.onToggle(widget.player),
          highlightColor: Colors.white,
          child: Container(
            alignment: Alignment.center,
            child: Transform.rotate(
              angle: getRotationByPos(constraints.biggest, position, context),
              child: AnimatedOpacity(
                duration: Duration(milliseconds: 300),
                opacity: textOpacity,
                child: ListenableBuilder(
                  listenable: widget.player,
                  builder: (context, _) {
                    final color = (255 * (math.min(widget.player.time.inSeconds, 10) / 10)).toInt();
                    return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        formatMMSS(widget.player.time),
                        style: TextStyle(fontSize: fontSize, color: Color.fromARGB(255, 255, color, color)),
                      ),
                      Text(
                        widget.player.name,
                        style: TextStyle(fontSize: fontSize * 0.4, color: Colors.white),
                      ),
                    ],
                  );},
                )
              )
            ),
          )
        )
      );
    });
  }
}

double getRotationByPos(Size size, Offset pos, BuildContext context) {
  final screen = MediaQuery.sizeOf(context);
  final center = pos + Offset(size.width / 2, size.height / 2);

  if (size.width > size.height) {
    return center.dy > screen.height / 2 ? 0 : math.pi;
  }
  return center.dx > screen.width / 2 ? -math.pi / 2 : math.pi / 2;
}

String formatMMSS(Duration d) {
  return '${d.inMinutes.abs()}:${(d.inSeconds.remainder(60).abs()).toString().padLeft(2, '0')}';
}
