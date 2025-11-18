import 'package:flutter/material.dart';
import 'package:eco_route_planner/models/route_option.dart';
import 'package:eco_route_planner/models/transport_mode.dart';
import 'package:eco_route_planner/services/mock_route_service.dart';

class RouteProvider with ChangeNotifier {
  String _origin = '';
  String _destination = '';
  TransportMode _selectedMode = TransportMode.walking;
  List<RouteOption> _routeOptions = [];
  RouteOption? _selectedRoute;
  bool _isCalculating = false;
  String? _errorMessage;

  String get origin => _origin;
  String get destination => _destination;
  TransportMode get selectedMode => _selectedMode;
  List<RouteOption> get routeOptions => _routeOptions;
  RouteOption? get selectedRoute => _selectedRoute;
  bool get isCalculating => _isCalculating;
  String? get errorMessage => _errorMessage;

  void setOrigin(String value) {
    _origin = value;
    notifyListeners();
  }

  void setDestination(String value) {
    _destination = value;
    notifyListeners();
  }

  void setTransportMode(TransportMode mode) {
    _selectedMode = mode;
    notifyListeners();
  }

  Future<bool> calculateRoutes() async {
    if (_origin.isEmpty || _destination.isEmpty) {
      _errorMessage = 'Please enter both origin and destination';
      notifyListeners();
      return false;
    }

    _isCalculating = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final routes = await MockRouteService.getEcoRoutes(
        _origin,
        _destination,
        _selectedMode,
      );
      _routeOptions = routes;
      if (routes.isNotEmpty) {
        _selectedRoute = routes.first; // Select eco route by default
      }
      _isCalculating = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to calculate routes: ${e.toString()}';
      _isCalculating = false;
      notifyListeners();
      return false;
    }
  }

  void selectRoute(RouteOption route) {
    _selectedRoute = route;
    notifyListeners();
  }

  void clearRoutes() {
    _routeOptions = [];
    _selectedRoute = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
