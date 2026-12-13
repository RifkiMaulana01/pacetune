import 'dart:async';
import 'package:flutter/material.dart';
// Mengimpor file database_helper.dart dengan benar
import '../helpers/database_helper.dart';

class WorkoutProvider extends ChangeNotifier {
  bool _isActive = false;
  bool get isActive => _isActive;

  int currentHeartRate = 120;
  String currentZone = "Zone 2 (Stabil)";
  String currentPace = "5'45\" /km";
  double distanceKm = 0.0;
  int elapsedSeconds = 0;

  String trackTitle = "Jefferson";
  String artistName = "Fstvlst";
  int musicBpm = 130;

  Timer? _metricsTimer;

  void updateHeartRateSimulation(int hr) {
    currentHeartRate = hr;

    if (currentHeartRate >= 145) {
      currentZone = "Zone 4! Jantung Terlalu Cepat";
      currentPace = "7'20\" /km";
      trackTitle = "Sampai Jadi Debu";
      artistName = "Banda Neira";
      musicBpm = 70;
    } else {
      currentZone = "Zone 2 (Target Stabil)";
      currentPace = "5'45\" /km";
      trackTitle = "Jefferson";
      artistName = "Fstvlst";
      musicBpm = 130;
    }
    notifyListeners();
  }

  void startWorkout() {
    _isActive = true;
    elapsedSeconds = 0;
    distanceKm = 0.0;
    
    _metricsTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      elapsedSeconds++;
      distanceKm += 0.002;
      
      if (elapsedSeconds % 5 == 0) {
        int simulatedHr = 115 + (elapsedSeconds % 45); 
        updateHeartRateSimulation(simulatedHr);
      } else {
        notifyListeners();
      }
    });
  }

  void stopWorkout(String sessionTitle) async {
    _isActive = false;
    _metricsTimer?.cancel();

    final newSession = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'title': sessionTitle,
      'date_time': DateTime.now().toIso8601String(),
      'duration_seconds': elapsedSeconds,
      'distance_km': distanceKm,
      'avg_pace': currentPace,
      'avg_heart_rate': 130,
      'max_heart_rate': 155,
      'zone_2_percentage': 84.0,
    };

    final trackHistory = [
      {
        'session_id': newSession['id'],
        'track_title': trackTitle,
        'artist_name': artistName,
        'track_bpm': musicBpm,
        'user_bpm_at_track': currentHeartRate
      }
    ];

    // Memanggil metode penampung database lokal
    await DatabaseHelper.instance.insertWorkoutSession(newSession, trackHistory);
    
    currentHeartRate = 120; 
    currentZone = "Zone 2 (Target Stabil)";
    currentPace = "5'45\" /km";
    notifyListeners();
  }
}
