import 'dart:async';

import 'package:commander_time/models/player.dart';
import 'package:commander_time/views/board.dart';
import 'package:commander_time/views/player.dart';
import 'package:commander_time/widgets/player_square.dart';
import 'package:commander_time/widgets/radial_expansion.dart';
import 'package:flutter/material.dart';

enum TimerType {
  chessStyle,
  roundResetStyle,
}

class GameArguments {
  final List<Player> players;
  final Duration time;
  final TimerType timeType;

  GameArguments(this.players, this.time, this.timeType);
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final key = GlobalKey();
  late final Map<Player, GlobalKey> playerKeys;

  var isExpanded = false;
  var players = List<Player>.empty();
  var revealCenter = Offset.zero;
  late final TimerType timerType;
  late final Duration originalTime;

  Timer? _timer;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_isInitialized) return;

    final args = ModalRoute.of(context)!.settings.arguments as GameArguments;
    timerType = args.timeType;
    originalTime = args.time;

    players = args.players;
    for (var player in players) {
      player.time = originalTime;
    }
    playerKeys = {for (var player in players) player: GlobalKey()};

    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(oneSec, (_) {
      for (var player in players) {
        if (!player.active) continue;
        if (player.time > Duration.zero) {
          player.time -= oneSec;
        } else if (timerType != TimerType.roundResetStyle) {
          player.dead = true;
        }
      }
    });
    _isInitialized = true;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    onSelect(Player p) {
      if (!isExpanded) {
        for (var player in players) {
          player.active = false;
          if (timerType == TimerType.roundResetStyle && !player.dead) {
            player.time = originalTime;
          }
        }
        p.active = true;
      } else {
        while (players.length > 1) {
          var newActive = 0;
          for (var i = 0; i < players.length; i++) {
            if (players[i].active && i + 1 < players.length) {
              newActive = i+1;
            }
            players[i].active = false;
            if (timerType == TimerType.roundResetStyle && !players[i].dead) {
              players[i].time = originalTime;
            }
          }
          players[newActive].active = true;
          if(!players[newActive].dead) {
            break;
          }
        }
      }
    }

    onToggle(Player p) {
      final square = playerKeys[p]!.currentContext!.findRenderObject() as RenderBox;
      final body = key.currentContext!.findRenderObject() as RenderBox;
      setState(() {
        revealCenter = body.globalToLocal(square.localToGlobal(square.size.center(Offset.zero)));
        isExpanded = !isExpanded;
        for (var player in players) {
          player.active = false;
        }
        p.active = true;
      });
    }

    squares(Key Function(Player) key) => players
      .map((p) => PlayerSquare(key: key(p), player: p, onSelect: onSelect, onToggle: onToggle))
      .toList();

    // return Scaffold(
    //   appBar: AppBar(title: Text("test")),
    //   body: Stack(
      return Stack(
        key: key,
        fit: StackFit.expand,
        children: [
          BoardView(squares: squares((p) => playerKeys[p]!)),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: isExpanded ? 1 : 0),
            duration: Duration(milliseconds: 400),
            curve: Curves.easeInOut,
            child: PlayerView(squares: squares(ObjectKey.new)),
            builder: (context, progress, child) =>
              RadialExpansion(progress: progress, center: revealCenter, child: child!),
          ),
        ],
      //),
    );
  }
}
