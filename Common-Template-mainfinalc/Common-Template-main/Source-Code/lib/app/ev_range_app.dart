import 'package:material_ui/material_ui.dart';

import 'app_theme.dart';
import 'launch_flow.dart';

class EvRangeApp extends StatelessWidget {
  const EvRangeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EV Range Planner',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      home: const SplashScreen(),
    );
  }
}
