import 'package:flutter/material.dart';
import 'package:eco_route_planner/config/theme.dart';
import 'package:eco_route_planner/models/route_option.dart';
import 'package:eco_route_planner/models/transport_mode.dart';

class RouteCard extends StatelessWidget {
  final RouteOption route;
  final VoidCallback onTap;

  const RouteCard({
    Key? key,
    required this.route,
    required this.onTap,
  }) : super(key: key);

  IconData _getModeIcon() {
    switch (route.mode.displayName) {
      case 'Walking':
        return Icons.directions_walk;
      case 'Cycling':
        return Icons.directions_bike;
      case 'Public Transport':
        return Icons.directions_bus;
      default:
        return Icons.eco;
    }
  }

  Color _getEmissionColor() {
    if (route.emissionGrams == 0) return AppTheme.successGreen;
    if (route.emissionGrams < 50) return AppTheme.warningYellow;
    if (route.emissionGrams < 100) return Colors.orange;
    return AppTheme.errorRed;
  }

  @override
  Widget build(BuildContext context) {
    final isEco = route.type == 'eco';

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isEco ? AppTheme.primaryGreen : Colors.transparent,
          width: 2,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with type badge
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        _getModeIcon(),
                        color: AppTheme.primaryGreen,
                        size: 28,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        route.mode.displayName,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ],
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: isEco
                          ? AppTheme.primaryGreen
                          : AppTheme.surfaceGray,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      route.typeLabel,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: isEco
                                ? AppTheme.backgroundWhite
                                : AppTheme.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Route details
              Row(
                children: [
                  Expanded(
                    child: _InfoItem(
                      icon: Icons.straighten,
                      label: route.formattedDistance,
                    ),
                  ),
                  Expanded(
                    child: _InfoItem(
                      icon: Icons.access_time,
                      label: route.formattedDuration,
                    ),
                  ),
                  Expanded(
                    child: _InfoItem(
                      icon: Icons.eco,
                      label: route.formattedEmission,
                      color: _getEmissionColor(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Summary
              Text(
                route.summary,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.textTertiary,
                    ),
              ),

              // Eco badge
              if (route.isEcoFriendly) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(
                      Icons.verified,
                      color: AppTheme.successGreen,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Zero Emissions',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.successGreen,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;

  const _InfoItem({
    Key? key,
    required this.icon,
    required this.label,
    this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 16,
          color: color ?? AppTheme.textTertiary,
        ),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: color ?? AppTheme.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
