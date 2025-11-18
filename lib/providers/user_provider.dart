import 'package:flutter/material.dart';
import 'package:eco_route_planner/models/transport_mode.dart';

class UserProvider with ChangeNotifier {
  TransportMode _preferredMode = TransportMode.walking;

  TransportMode get preferredMode => _preferredMode;

  void setPreferredMode(TransportMode mode) {
    _preferredMode = mode;
    notifyListeners();
  }
}
