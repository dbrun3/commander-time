import 'package:commander_time/pages/game.dart';
import 'package:flutter/material.dart';

class TimerChoice extends StatelessWidget {
  const TimerChoice({
    super.key,
    required this.selected,
    required this.onSelectionChanged,
  });

  final TimerType selected;
  final Function(TimerType) onSelectionChanged;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<TimerType>(
      style: ButtonStyle(),
      segments: const <ButtonSegment<TimerType>>[
        ButtonSegment<TimerType>(
          value: TimerType.chessStyle,
          label: Text('Chess Style'),
          icon: Icon(Icons.person),
        ),
        ButtonSegment<TimerType>(
          value: TimerType.roundResetStyle,
          label: Text('Round Reset'),
          icon: Icon(Icons.punch_clock),
        ),
      ],
      selected: <TimerType>{selected},
      onSelectionChanged: (newSelection) => onSelectionChanged(newSelection.first),
    );
  }
}
