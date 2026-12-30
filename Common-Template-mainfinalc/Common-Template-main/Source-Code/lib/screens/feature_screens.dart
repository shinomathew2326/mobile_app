import 'package:material_ui/material_ui.dart';

import '../app/app_theme.dart';

class RangeScreen extends StatelessWidget {
  const RangeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _FeatureLanding(
      eyebrow: 'RANGE & BATTERY',
      title: 'Know your real range.',
      description:
          'Build an estimate from your battery, vehicle load, speed, road, '
          'weather and driving style.',
      icon: Icons.battery_charging_full_rounded,
      status: 'Vehicle details needed',
      details: [
        'Battery capacity and current charge',
        'Passenger and luggage load',
        'Speed, terrain and weather impact',
      ],
    );
  }
}

class TripsScreen extends StatelessWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _FeatureLanding(
      eyebrow: 'JOURNEY PLANNER',
      title: 'Plan before you go.',
      description:
          'Compare your planned distance with estimated usable battery and '
          'your chosen arrival reserve.',
      icon: Icons.route_rounded,
      status: 'No saved trips yet',
      details: [
        'Origin and destination',
        'Journey energy estimate',
        'Risk level and suggested charging plan',
      ],
    );
  }
}

class ChargingScreen extends StatelessWidget {
  const ChargingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _FeatureLanding(
      eyebrow: 'CHARGING',
      title: 'Find a charge, with context.',
      description:
          'Station details will be sourced from OpenStreetMap-compatible data. '
          'Live connector availability may not be provided.',
      icon: Icons.ev_station_rounded,
      status: 'Location access not requested',
      details: [
        'Nearby station discovery',
        'Charger power and connector details when listed',
        'Charging time estimates',
      ],
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _FeatureLanding(
      eyebrow: 'VEHICLE & SETTINGS',
      title: 'Your EV, your defaults.',
      description:
          'Save vehicle specifications and preferences locally so planning '
          'can work without an account or network connection.',
      icon: Icons.directions_car_filled_rounded,
      status: 'Profile not configured',
      details: [
        'Battery capacity and reference efficiency',
        'Preferred driving mode and theme',
        'About the EV Range Planner project',
      ],
    );
  }
}

class _FeatureLanding extends StatelessWidget {
  const _FeatureLanding({
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.icon,
    required this.status,
    required this.details,
  });

  final String eyebrow;
  final String title;
  final String description;
  final IconData icon;
  final String status;
  final List<String> details;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 650),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                eyebrow,
                style: textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                description,
                style: textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 48,
                            width: 48,
                            decoration: BoxDecoration(
                              color: AppTheme.electricGreen
                                  .withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(
                              icon,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              status,
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      for (final detail in details)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.check_circle_outline_rounded,
                                size: 19,
                                color: theme.colorScheme.primary,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  detail,
                                  style: textTheme.bodyMedium?.copyWith(
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Planning estimates are not a substitute for your vehicle’s '
                'range display or verified route and charger information.',
                style: textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
