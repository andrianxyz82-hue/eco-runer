import 'package:latlong2/latlong.dart';
import 'package:eco_route_planner/models/route_option.dart';
import 'package:eco_route_planner/models/transport_mode.dart';

class MockRouteService {
  static double calculateEmissions(TransportMode mode, double distanceKm) {
    switch (mode) {
      case TransportMode.walking:
        return 0.0;
      case TransportMode.cycling:
        return 0.0;
      case TransportMode.publicTransport:
        // Average: bus 80g/km, train 40g/km = 60g/km
        return distanceKm * 60.0;
      case TransportMode.autoEco:
        return 0.0; // Auto eco chooses walking/cycling
    }
  }

  static Future<List<RouteOption>> getEcoRoutes(
    String origin,
    String destination,
    TransportMode selectedMode,
  ) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    // Mock coordinates for London area
    final originLatLng = const LatLng(51.5074, -0.1278); // Hyde Park
    final destinationLatLng = const LatLng(51.5055, -0.0754); // Tower Bridge

    // Generate mock polyline (simplified path)
    final mockPolyline = _generateMockPolyline(originLatLng, destinationLatLng);

    final routes = <RouteOption>[];

    // Base distance in km
    const baseDistance = 3.2;

    if (selectedMode == TransportMode.autoEco) {
      // Return eco-friendly options only
      routes.addAll([
        _createWalkingRoute(baseDistance, mockPolyline),
        _createCyclingRoute(baseDistance, mockPolyline),
      ]);
    } else {
      // Return 3 options: fastest, shortest, eco
      switch (selectedMode) {
        case TransportMode.walking:
          routes.addAll([
            RouteOption(
              id: '1',
              type: 'fastest',
              mode: TransportMode.walking,
              distanceKm: baseDistance + 0.2,
              durationMinutes: 42,
              emissionGrams: 0,
              polyline: mockPolyline,
              summary: 'Via main roads, flat terrain',
            ),
            RouteOption(
              id: '2',
              type: 'shortest',
              mode: TransportMode.walking,
              distanceKm: baseDistance,
              durationMinutes: 45,
              emissionGrams: 0,
              polyline: mockPolyline,
              summary: 'Direct route through park',
            ),
            RouteOption(
              id: '3',
              type: 'eco',
              mode: TransportMode.walking,
              distanceKm: baseDistance + 0.1,
              durationMinutes: 44,
              emissionGrams: 0,
              polyline: mockPolyline,
              summary: 'Scenic route with green spaces',
            ),
          ]);
          break;

        case TransportMode.cycling:
          routes.addAll([
            RouteOption(
              id: '4',
              type: 'fastest',
              mode: TransportMode.cycling,
              distanceKm: baseDistance + 0.3,
              durationMinutes: 18,
              emissionGrams: 0,
              polyline: mockPolyline,
              summary: 'Via cycle superhighway',
            ),
            RouteOption(
              id: '5',
              type: 'shortest',
              mode: TransportMode.cycling,
              distanceKm: baseDistance,
              durationMinutes: 22,
              emissionGrams: 0,
              polyline: mockPolyline,
              summary: 'Direct route, minimal traffic',
            ),
            RouteOption(
              id: '6',
              type: 'eco',
              mode: TransportMode.cycling,
              distanceKm: baseDistance + 0.2,
              durationMinutes: 20,
              emissionGrams: 0,
              polyline: mockPolyline,
              summary: 'Quiet streets and cycle paths',
            ),
          ]);
          break;

        case TransportMode.publicTransport:
          routes.addAll([
            RouteOption(
              id: '7',
              type: 'fastest',
              mode: TransportMode.publicTransport,
              distanceKm: baseDistance + 0.5,
              durationMinutes: 15,
              emissionGrams: calculateEmissions(
                  TransportMode.publicTransport, baseDistance + 0.5),
              polyline: mockPolyline,
              summary: 'Express bus, fewer stops',
            ),
            RouteOption(
              id: '8',
              type: 'shortest',
              mode: TransportMode.publicTransport,
              distanceKm: baseDistance,
              durationMinutes: 20,
              emissionGrams: calculateEmissions(
                  TransportMode.publicTransport, baseDistance),
              polyline: mockPolyline,
              summary: 'Direct bus route',
            ),
            RouteOption(
              id: '9',
              type: 'eco',
              mode: TransportMode.publicTransport,
              distanceKm: baseDistance + 0.3,
              durationMinutes: 18,
              emissionGrams: calculateEmissions(
                  TransportMode.publicTransport, baseDistance + 0.3) * 0.7,
              polyline: mockPolyline,
              summary: 'Electric bus + metro combination',
            ),
          ]);
          break;

        default:
          break;
      }
    }

    // Sort by emissions (eco-friendly first)
    routes.sort((a, b) => a.emissionGrams.compareTo(b.emissionGrams));

    return routes;
  }

  static RouteOption _createWalkingRoute(
      double baseDistance, List<LatLng> polyline) {
    return RouteOption(
      id: 'walk_eco',
      type: 'eco',
      mode: TransportMode.walking,
      distanceKm: baseDistance,
      durationMinutes: 45,
      emissionGrams: 0,
      polyline: polyline,
      summary: 'Zero emissions walking route',
    );
  }

  static RouteOption _createCyclingRoute(
      double baseDistance, List<LatLng> polyline) {
    return RouteOption(
      id: 'cycle_eco',
      type: 'eco',
      mode: TransportMode.cycling,
      distanceKm: baseDistance,
      durationMinutes: 20,
      emissionGrams: 0,
      polyline: polyline,
      summary: 'Zero emissions cycling route',
    );
  }

  static List<LatLng> _generateMockPolyline(LatLng start, LatLng end) {
    // Generate a simple curved path between start and end
    final points = <LatLng>[];
    const steps = 20;

    for (int i = 0; i <= steps; i++) {
      final t = i / steps;
      final lat = start.latitude + (end.latitude - start.latitude) * t;
      final lng = start.longitude + (end.longitude - start.longitude) * t;

      // Add slight curve
      final offset = 0.005 * (1 - (2 * t - 1) * (2 * t - 1));
      points.add(LatLng(lat + offset, lng));
    }

    return points;
  }
}
