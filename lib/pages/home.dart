import 'dart:math';

import 'package:commander_time/pages/game.dart';
import 'package:commander_time/widgets/color_picker.dart';
import 'package:commander_time/models/player.dart';
import 'package:commander_time/widgets/timer_selector.dart';
import 'package:flutter/material.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final List<Player> _players = [Player(colors[1]), Player(colors[4]), Player(colors[9]), Player(colors[13])];
  TimerType timeType = TimerType.chessStyle;
  TimeOfDay timer = TimeOfDay(hour: 1, minute: 0);


  final timerTextStyle = TextStyle(fontSize: 64, fontWeight: FontWeight(100));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Commander Time ⚔️', )),
      floatingActionButton: FloatingActionButton.large(
        child: ImageIcon(AssetImage("assets/swords.png"), size: 48),
        onPressed: () => {
          if (_formKey.currentState!.validate()) {
            Navigator.pushNamed(
              context,
              '/game',
              arguments: GameArguments(
                _players,
                Duration(hours: timer.hour, minutes: timer.minute),
                timeType
              )
            )
          }
        }
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUnfocus,
          child: Padding(
            padding: EdgeInsetsGeometry.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                // Time Selector
                TextButton(
                  onPressed: () async {
                      var newTime = await showTimePicker(
                        context: context,
                        initialTime: timer,
                        initialEntryMode: TimePickerEntryMode.input,
                        builder: (BuildContext context, Widget? child) {
                          return Theme(
                            data: Theme.of(
                              context,
                            ),
                            child: Directionality(
                              textDirection: TextDirection.ltr,
                              child: MediaQuery(
                                data: MediaQuery.of(context).copyWith(
                                  alwaysUse24HourFormat: true,
                                ),
                                child: child!,
                              ),
                            ),
                          );
                        }
                      );
                      setState(()=> timer = newTime ?? timer);
                  },
                  child: Padding(
                    padding: EdgeInsetsGeometry.symmetric(horizontal: 24, vertical: 12),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text((timer.hour < 10 ? "0" : "") + timer.hour.toString(), style: timerTextStyle),
                        Text(":", style: timerTextStyle),
                        Text((timer.minute < 10 ? "0" : "") + timer.minute.toString(), style: timerTextStyle),
                      ]
                    ),
                  )
                ),
                // Timer Type Selector
                TimerChoice(
                  selected: timeType,
                  onSelectionChanged: (t) => setState(() => (
                    timeType = t,
                    timer = timeType == TimerType.chessStyle ? TimeOfDay(hour: 1, minute: 0) : TimeOfDay(hour: 0, minute: 5)
                  )),
                ),

                // Player Form Fields
                ..._players.asMap().entries.map((e) => Container(
                  key: ObjectKey(e.value),
                  margin: EdgeInsets.all(5),
                  height: 80,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Remove button
                      Padding(
                        padding: EdgeInsetsGeometry.fromLTRB(0, 22, 0, 0),
                        child: CloseButton(
                          style: ButtonStyle(iconSize: WidgetStatePropertyAll(16)),
                          onPressed: ()=>{
                            setState(()=>_players.removeAt(e.key))
                          }
                        ),
                      ),

                      // Name field
                      Expanded(
                        child: Padding(
                          padding: EdgeInsetsGeometry.fromLTRB(0, 18, 8, 0),
                          child: TextFormField(
                            initialValue: e.value.name,
                            decoration: InputDecoration(
                              hintText: "Player ${e.key + 1}",
                              errorStyle: TextStyle(fontSize: 10, height: 0),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Fill in player name';
                              }
                              if (_players.asMap().entries
                                  .where((p)=>(p.key != e.key))
                                  .map((p)=>(p.value.name))
                                  .contains(value)) {
                                return 'Names must be unique';
                              }
                              return null;
                            },
                            onChanged: (value) => _players[e.key].name = value,
                          ),
                        )
                      ),

                      // Color picker
                      Center(
                        child: ColorPickerWidget(
                          pickerColor: _players[e.key].color,
                          onColorPicked: (c) => setState(() => _players[e.key].color = c),
                        )
                      )
                    ]
                  ),
                )),

                // Add Player Button
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(()=>_players.add(Player(colors[Random().nextInt(20)])));
                    },
                    child: const Text('Add Player'),
                  )
                ),

                const SizedBox(height: 80),
              ],
            ),
          )
        )
      )
    );
  }
}