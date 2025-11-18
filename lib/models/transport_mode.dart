enum TransportMode {
  walking,
  cycling,
  publicTransport,
  autoEco,
}

extension TransportModeExtension on TransportMode {
  String get displayName {
    switch (this) {
      case TransportMode.walking:
        return 'Walking';
      case TransportMode.cycling:
        return 'Cycling';
      case TransportMode.publicTransport:
        return 'Public Transport';
      case TransportMode.autoEco:
        return 'Auto Eco';
    }
  }

  String get iconName {
    switch (this) {
      case TransportMode.walking:
        return 'walk';
      case TransportMode.cycling:
        return 'bike';
      case TransportMode.publicTransport:
        return 'bus';
      case TransportMode.autoEco:
        return 'leaf';
    }
  }
}
