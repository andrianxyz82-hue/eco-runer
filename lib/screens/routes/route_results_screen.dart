import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import 'package:eco_route_planner/config/theme.dart';
import 'package:eco_route_planner/config/routes.dart';
import 'package:eco_route_planner/providers/route_provider.dart';
import 'package:eco_route_planner/widgets/route_card.dart';

class RouteResultsScreen extends StatelessWidget {
  const RouteResultsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Route Options'),
      ),
      body: Consumer<RouteProvider>(
        builder: (context, routeProvider, _) {
          if (routeProvider.routeOptions.isEmpty) {
            return const Center(
              child: Text('No routes available'),
            );
          }

          final selectedRoute = routeProvider.selectedRoute;

          return Column(
            children: [
              // Map preview
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.3,
                child: FlutterMap(
                  options: MapOptions(
                    initialCenter: selectedRoute?.polyline.isNotEmpty == true
                        ? selectedRoute!.polyline.first
                        : const LatLng(51.5074, -0.1278),
                    initialZoom: 13.0,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.eco.route_planner',
                    ),
                    if (selectedRoute != null &&
                        selectedRoute.polyline.isNotEmpty)
                      PolylineLayer(
                        polylines: [
                          Polyline(
                            points: selectedRoute.polyline,
                            strokeWidth: 4.0,
                            color: AppTheme.primaryGreen,
                          ),
                        ],
                      ),
                  ],
                ),
              ),

              // Route options list
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: routeProvider.routeOptions.length,
                  itemBuilder: (context, index) {
                    final route = routeProvider.routeOptions[index];
                    return RouteCard(
                      route: route,
                      onTap: () {
                        routeProvider.selectRoute(route);
                        Navigator.pushNamed(context, AppRoutes.routeDetail);
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
