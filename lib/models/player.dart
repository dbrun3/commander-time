import 'package:flutter/material.dart';

class Player extends ChangeNotifier {
  String name = "";
  Color color;
  Player(this.color);

  bool _active = false;
  bool get active => _active;
  set active(bool v) {
    _active = v;
    notifyListeners();
  }

  late Duration _time;
  Duration get time => _time;
  set time(Duration v) {
    _time = v;
    notifyListeners();
  }

  bool _dead = false;
  bool get dead => _dead;
  set dead(bool v) {
    _dead = v;
    notifyListeners();
  }
}