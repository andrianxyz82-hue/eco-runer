import 'package:latlong2/latlong.dart';
import 'package:eco_route_planner/models/transport_mode.dart';

class RouteOption {
  final String id;
  final String type; // 'fastest', 'shortest', 'eco'
  final TransportMode mode;
  final double distanceKm;
  final int durationMinutes;
  final double emissionGrams;
  final List<LatLng> polyline;
  final String summary;

  RouteOption({
    required this.id,
    required this.type,
    required this.mode,
    required this.distanceKm,
    required this.durationMinutes,
    required this.emissionGrams,
    required this.polyline,
    required this.summary,
  });

  String get formattedDistance => '${distanceKm.toStringAsFixed(1)} km';
  String get formattedDuration => '$durationMinutes min';
  String get formattedEmission => '${emissionGrams.toStringAsFixed(0)} g CO₂';

  bool get isEcoFriendly => emissionGrams == 0;

  String get typeLabel {
    switch (type) {
      case 'fastest':
        return 'Fastest Route';
      case 'shortest':
        return 'Shortest Route';
      case 'eco':
        return 'Eco Route';
      default:
        return 'Route';
    }
  }

  String get savingsText {
    if (emissionGrams == 0) {
      return 'Zero emissions!';
    } else if (emissionGrams < 50) {
      return 'Low carbon footprint';
    } else if (emissionGrams < 100) {
      return 'Moderate emissions';
    } else {
      return 'Consider greener options';
    }
  }
}
