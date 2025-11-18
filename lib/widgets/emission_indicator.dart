import 'package:flutter/material.dart';
import 'package:eco_route_planner/config/theme.dart';

class EmissionIndicator extends StatelessWidget {
  final double emissionGrams;
  final bool large;

  const EmissionIndicator({
    Key? key,
    required this.emissionGrams,
    this.large = true,
  }) : super(key: key);

  Color _getEmissionColor() {
    if (emissionGrams == 0) return AppTheme.successGreen;
    if (emissionGrams < 50) return AppTheme.warningYellow;
    if (emissionGrams < 100) return Colors.orange;
    return AppTheme.errorRed;
  }

  IconData _getEmissionIcon() {
    if (emissionGrams == 0) return Icons.eco;
    return Icons.cloud;
  }

  String _getEmissionLabel() {
    if (emissionGrams == 0) return 'Zero Emissions!';
    if (emissionGrams < 50) return 'Low Carbon';
    if (emissionGrams < 100) return 'Moderate Carbon';
    return 'High Carbon';
  }

  @override
  Widget build(BuildContext context) {
    final color = _getEmissionColor();

    return Container(
      padding: EdgeInsets.all(large ? 24 : 16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color, width: 2),
      ),
      child: Column(
        children: [
          Icon(
            _getEmissionIcon(),
            color: color,
            size: large ? 48 : 32,
          ),
          SizedBox(height: large ? 12 : 8),
          Text(
            '${emissionGrams.toStringAsFixed(0)} g',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontSize: large ? 32 : 24,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
          ),
          SizedBox(height: large ? 8 : 4),
          Text(
            'CO₂ Emissions',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textSecondary,
                ),
          ),
          SizedBox(height: large ? 16 : 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _getEmissionLabel(),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.backgroundWhite,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
