# EV Range Planner — Implementation Plan

## Goal

Help electric-vehicle drivers plan dependable trips by estimating usable range from
vehicle capacity, state of charge, payload, speed, terrain, and weather; identifying
estimated charging stops; and clearly warning when a route is too close to the
available range. The app should work offline and present all figures as planning
estimates, not guarantees.

## Screens and navigation

- **Splash and welcome** — animated EV identity, tagline, and entry into the app.
- **Home** — vehicle readiness, estimated range when configured, battery status,
  recent trip, and quick access to the main features.
- **Range** — calculate actual range from battery, vehicle, driving, road, and
  weather inputs; compare ideal and adjusted estimates and show battery alerts.
- **Trips** — plan origin/destination journeys, show route confidence and battery
  risk, and review saved trip estimates offline.
- **Charging** — locate nearby OpenStreetMap-listed stations when online and estimate
  charging time. Live availability is never inferred from static listings.
- **Profile** — vehicle defaults, driving preference, theme, location settings, and
  project information.
- **Efficiency and alerts** — explain consumption factors and provide actionable
  recommendations based on the entered trip conditions.

Bottom navigation: **Home**, **Range**, **Trips**, **Charging**, **Profile**.
Calculator, planner, station, and efficiency details are reachable from these
sections and dashboard actions.

## Data model and offline persistence

- `VehicleProfile`: model, curb weight, battery capacity/health, baseline
  consumption (kWh/100 km), current charge, minimum arrival reserve, and preferred
  charging power.
- `TripRequest`: origin/destination, route-distance source, passenger and luggage
  weights, average speed, driving style, air-conditioning, terrain, and weather.
- `TripEstimate`: available energy, adjusted consumption, estimated range, arrival
  charge, ideal-versus-realistic comparison, risk classification, suggested stop
  distances, and charging duration with assumptions.
- `SavedTrip`: request and estimate, route details, and local creation timestamp.
- `ChargingStation`: OpenStreetMap metadata and coordinates, with availability
  clearly marked unknown unless a source verifies it.
- Use `shared_preferences` for a small versioned JSON document containing the vehicle
  profile and saved trips. The app remains usable without network access; no account
  or backend is required. Handle missing or invalid saved data explicitly and retain
  safe defaults rather than presenting corrupted values as valid.

## Theme and proposed `lib/` structure

Use Material 3 with coordinated light and dark color schemes, dark mode by default,
and touch-friendly layouts that remain readable at phone and browser widths.

```text
lib/
  main.dart
  app/
    ev_range_app.dart
    app_theme.dart
    launch_flow.dart
    main_navigation.dart
  models/
    vehicle_profile.dart
    trip_request.dart
    trip_estimate.dart
    saved_trip.dart
  services/
    local_storage_service.dart
    range_calculator.dart
  screens/
    home_screen.dart
    feature_screens.dart
    range_calculator_screen.dart
    trip_planner_screen.dart
    charging_stations_screen.dart
    charging_time_screen.dart
    efficiency_screen.dart
    alerts_screen.dart
  widgets/
    range_summary_card.dart
    risk_badge.dart
    charging_stop_card.dart
```

## Milestones

| Milestone | Deliverable | Screenshot | Verification |
|---|---|---|---|
| **M1 — App foundation** | Establish project metadata, splash and welcome flow, Material 3 light/dark themes, five-item bottom navigation, and a dashboard/feature shell with no fabricated range or station data. | `assets/screenshots/01-dashboard.png` | `flutter analyze`; `flutter test` |
| **M2 — Vehicle profile and persistence** | Add validated vehicle capacity, reference efficiency, current charge, battery health, vehicle/load defaults, and local persistence. | `assets/screenshots/02-vehicle-profile.png` | `flutter analyze`; `flutter test` |
| **M3 — Range calculator and alerts** | Implement a documented/tested consumption model for load, speed, style, AC, terrain, and weather; show range, energy, comparisons, and actionable risk warnings. | `assets/screenshots/03-range-calculator.png` | `flutter analyze`; `flutter test` including calculation boundaries |
| **M4 — Trip planner** | Add validated origin/destination planning, real route lookup when available, explicit estimated-distance fallback, arrival reserve/risk analysis, and saved journey estimates. | `assets/screenshots/04-trip-planner.png` | `flutter analyze`; `flutter test` for route fallback and risk categories |
| **M5 — Charging and efficiency** | Add location-aware OpenStreetMap-compatible station discovery, unverified-data labels, navigation handoff, charging-time calculations, and efficiency insights. | `assets/screenshots/05-charging-efficiency.png` | `flutter analyze`; `flutter test` for charging time and permission/error states |
| **M6 — History and release** | Complete local trip/calculation history, profile/about/settings, error/empty states, responsive and theme polish; build APK and source ZIP when Android tooling is available. | `assets/screenshots/06-trip-history.png` | `flutter analyze`; `flutter test`; `flutter build apk --release` |

Each screenshot is to be captured from the actually running Chrome app at the
milestone, in sequence, only if capture is available; otherwise the checkpoint must
say **screenshot not captured**.

## Risks and open questions

- Range depends on vehicle-specific behavior, driving style, temperature, elevation,
  and live conditions. The initial app has no connected vehicle, weather, maps, or
  charger-availability service; estimates and stop locations must be labeled as
  approximations and verified by the driver.
- Adjustment factors for speed, payload, terrain, and weather need conservative,
  transparent defaults and focused tests. They should not be presented as certified
  vehicle data.
- `shared_preferences` is appropriate for this small local-only dataset, but saved
  data needs a schema version and explicit decode-failure handling.
- Flutter, Android tooling (`adb`), and Python were unavailable or nonfunctional in
  the initial audit. Actual app builds, tests, and screenshots cannot be verified
  until the needed tools are usable. A local Git repository and `origin` are now
  configured; commits and pushes remain subject to the checkpoint workflow.
- Proposed app name: **EV Range Planner**. Proposed package id:
  `com.example.ev_range_planner` (placeholder pending confirmation before project
  scaffolding).
