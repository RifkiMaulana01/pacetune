import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/workout_provider.dart';
import 'screens/workout_screen.dart';

void main() {
  runApp(const PaceTuneApp());
}

class PaceTuneApp extends StatelessWidget {
  const PaceTuneApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => WorkoutProvider()),
      ],
      child: MaterialApp(
        title: 'PaceTune',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF0B0B0E),
          primaryColor: const Color(0xFF1DB954),
          fontFamily: 'Segoe UI',
        ),
        home: const WorkoutScreen(),
      ),
    );
  }
}
