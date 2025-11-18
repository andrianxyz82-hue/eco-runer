import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import 'package:eco_route_planner/config/theme.dart';
import 'package:eco_route_planner/config/routes.dart';
import 'package:eco_route_planner/providers/route_provider.dart';
import 'package:eco_route_planner/widgets/eco_button.dart';
import 'package:eco_route_planner/widgets/transport_mode_selector.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _originController = TextEditingController();
  final TextEditingController _destinationController = TextEditingController();

  @override
  void dispose() {
    _originController.dispose();
    _destinationController.dispose();
    super.dispose();
  }

  Future<void> _handleFindRoute() async {
    final routeProvider = Provider.of<RouteProvider>(context, listen: false);

    routeProvider.setOrigin(_originController.text);
    routeProvider.setDestination(_destinationController.text);

    final success = await routeProvider.calculateRoutes();

    if (success && mounted) {
      Navigator.pushNamed(context, AppRoutes.routeResults);
    } else if (routeProvider.errorMessage != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(routeProvider.errorMessage!),
          backgroundColor: AppTheme.errorRed,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Eco Route Planner'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.profile);
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          // Map layer
          FlutterMap(
            options: MapOptions(
              initialCenter: const LatLng(51.5074, -0.1278), // London
              initialZoom: 13.0,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.eco.route_planner',
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    width: 40.0,
                    height: 40.0,
                    point: const LatLng(51.5074, -0.1278),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppTheme.primaryGreen,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                      ),
                      child: const Icon(
                        Icons.location_on,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Input overlay card
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: AppTheme.backgroundWhite,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Handle bar
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        margin: const EdgeInsets.only(bottom: 20),
                        decoration: BoxDecoration(
                          color: AppTheme.borderGray,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),

                    // Origin input
                    TextField(
                      controller: _originController,
                      decoration: InputDecoration(
                        hintText: 'Start Location',
                        prefixIcon: const Icon(Icons.my_location,
                            color: AppTheme.primaryGreen),
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.clear,
                              color: AppTheme.textTertiary),
                          onPressed: () => _originController.clear(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Destination input
                    TextField(
                      controller: _destinationController,
                      decoration: InputDecoration(
                        hintText: 'Destination',
                        prefixIcon: const Icon(Icons.place,
                            color: AppTheme.errorRed),
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.clear,
                              color: AppTheme.textTertiary),
                          onPressed: () => _destinationController.clear(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Transport mode label
                    Text(
                      'Choose Transport Mode',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 16),

                    // Transport mode selector
                    Consumer<RouteProvider>(
                      builder: (context, routeProvider, _) {
                        return TransportModeSelector(
                          selectedMode: routeProvider.selectedMode,
                          onModeSelected: (mode) {
                            routeProvider.setTransportMode(mode);
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 24),

                    // Find route button
                    Consumer<RouteProvider>(
                      builder: (context, routeProvider, _) {
                        return EcoButton(
                          text: 'Find Eco Route',
                          isLoading: routeProvider.isCalculating,
                          onPressed: _handleFindRoute,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Loading overlay
          Consumer<RouteProvider>(
            builder: (context, routeProvider, _) {
              if (routeProvider.isCalculating) {
                return Container(
                  color: Colors.black.withOpacity(0.3),
                  child: Center(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  AppTheme.primaryGreen),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Calculating eco routes...',
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }
}
