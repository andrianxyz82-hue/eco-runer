import 'package:flutter/material.dart';
import 'package:eco_route_planner/config/theme.dart';
import 'package:eco_route_planner/models/transport_mode.dart';

class TransportModeSelector extends StatelessWidget {
  final TransportMode selectedMode;
  final ValueChanged<TransportMode> onModeSelected;

  const TransportModeSelector({
    Key? key,
    required this.selectedMode,
    required this.onModeSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: TransportMode.values.map((mode) {
        final isSelected = mode == selectedMode;
        return _ModeButton(
          mode: mode,
          isSelected: isSelected,
          onTap: () => onModeSelected(mode),
        );
      }).toList(),
    );
  }
}

class _ModeButton extends StatelessWidget {
  final TransportMode mode;
  final bool isSelected;
  final VoidCallback onTap;

  const _ModeButton({
    Key? key,
    required this.mode,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  IconData _getIcon() {
    switch (mode) {
      case TransportMode.walking:
        return Icons.directions_walk;
      case TransportMode.cycling:
        return Icons.directions_bike;
      case TransportMode.publicTransport:
        return Icons.directions_bus;
      case TransportMode.autoEco:
        return Icons.eco;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: isSelected
                  ? AppTheme.primaryGreen
                  : AppTheme.backgroundWhite,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? AppTheme.primaryGreen : AppTheme.borderGray,
                width: 2,
              ),
              boxShadow: [
                if (isSelected)
                  BoxShadow(
                    color: AppTheme.primaryGreen.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
              ],
            ),
            child: Icon(
              _getIcon(),
              color: isSelected
                  ? AppTheme.backgroundWhite
                  : AppTheme.textTertiary,
              size: 32,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            mode.displayName.split(' ').first,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected
                      ? AppTheme.primaryGreen
                      : AppTheme.textTertiary,
                ),
          ),
        ],
      ),
    );
  }
}
