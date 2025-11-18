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

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  final TextEditingController _originController = TextEditingController();
  final TextEditingController _destinationController = TextEditingController();
  final MapController _mapController = MapController();
  
  bool _isBottomSheetVisible = true;
  LatLng _currentLocation = const LatLng(51.5074, -0.1278); // Default: London
  double _currentZoom = 13.0;

  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0, 1),
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _originController.dispose();
    _destinationController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _toggleBottomSheet() {
    setState(() {
      _isBottomSheetVisible = !_isBottomSheetVisible;
      if (_isBottomSheetVisible) {
        _animationController.reverse();
      } else {
        _animationController.forward();
      }
    });
  }

  void _moveToCurrentLocation() {
    // Simulate getting current location
    setState(() {
      _currentLocation = const LatLng(51.5074, -0.1278);
      _currentZoom = 15.0;
    });
    
    _mapController.move(_currentLocation, _currentZoom);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: const [
            Icon(Icons.location_on, color: Colors.white),
            SizedBox(width: 8),
            Text('Moved to your current location'),
          ],
        ),
        backgroundColor: AppTheme.primaryGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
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
      body: Stack(
        children: [
          // Map layer (full screen)
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _currentLocation,
              initialZoom: _currentZoom,
              minZoom: 3.0,
              maxZoom: 18.0,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.eco.route_planner',
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    width: 50.0,
                    height: 50.0,
                    point: _currentLocation,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppTheme.primaryGreen,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 4),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.primaryGreen.withOpacity(0.5),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.person,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Top App Bar (transparent background)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Menu button with white background
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.menu, color: AppTheme.textPrimary),
                        onPressed: () {
                          // Show menu
                        },
                      ),
                    ),
                    
                    // Profile button
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.person, color: AppTheme.primaryGreen),
                        onPressed: () {
                          Navigator.pushNamed(context, AppRoutes.profile);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Toggle button for bottom sheet
          if (!_isBottomSheetVisible)
            Positioned(
              bottom: 24,
              left: 0,
              right: 0,
              child: Center(
                child: FloatingActionButton.extended(
                  onPressed: _toggleBottomSheet,
                  backgroundColor: AppTheme.primaryGreen,
                  icon: const Icon(Icons.keyboard_arrow_up),
                  label: const Text('Show Route Options'),
                ),
              ),
            ),

          // Floating Action Button - Current Location
          Positioned(
            bottom: _isBottomSheetVisible ? 420 : 100,
            right: 16,
            child: FloatingActionButton(
              onPressed: _moveToCurrentLocation,
              backgroundColor: Colors.white,
              child: const Icon(
                Icons.my_location,
                color: AppTheme.primaryGreen,
              ),
            ),
          ),

          // Bottom Sheet
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SlideTransition(
              position: _slideAnimation,
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.backgroundWhite,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 20,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: SafeArea(
                  top: false,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Handle bar with hide button
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 40,
                              height: 4,
                              decoration: BoxDecoration(
                                color: AppTheme.borderGray,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                            const Spacer(),
                            IconButton(
                              icon: const Icon(Icons.keyboard_arrow_down),
                              onPressed: _toggleBottomSheet,
                              color: AppTheme.textTertiary,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),

                        // Title
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppTheme.primaryGreen.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.location_on,
                                color: AppTheme.primaryGreen,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Plan Your Route',
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Origin input
                        Container(
                          decoration: BoxDecoration(
                            color: AppTheme.surfaceGray,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppTheme.borderGray),
                          ),
                          child: TextField(
                            controller: _originController,
                            decoration: InputDecoration(
                              hintText: 'From: Your Location',
                              prefixIcon: Container(
                                margin: const EdgeInsets.all(12),
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: AppTheme.primaryGreen,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              suffixIcon: IconButton(
                                icon: const Icon(Icons.clear, size: 20),
                                onPressed: () => _originController.clear(),
                                color: AppTheme.textTertiary,
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 16,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Destination input
                        Container(
                          decoration: BoxDecoration(
                            color: AppTheme.surfaceGray,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppTheme.borderGray),
                          ),
                          child: TextField(
                            controller: _destinationController,
                            decoration: InputDecoration(
                              hintText: 'To: Choose Destination',
                              prefixIcon: Container(
                                margin: const EdgeInsets.all(12),
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: Colors.orange.shade400,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              suffixIcon: IconButton(
                                icon: const Icon(Icons.clear, size: 20),
                                onPressed: () => _destinationController.clear(),
                                color: AppTheme.textTertiary,
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 16,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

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
                              'Finding eco routes...',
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
