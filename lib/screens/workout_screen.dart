import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/workout_provider.dart';

class WorkoutScreen extends StatelessWidget {
  const WorkoutScreen({Key? key}) : super(key: key);

  String _formatDuration(int totalSeconds) {
    int minutes = totalSeconds ~/ 60;
    int seconds = totalSeconds % 60;
    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    final workoutProvider = Provider.of<WorkoutProvider>(context);
    bool isSafe = workoutProvider.currentHeartRate < 145;

    // KUNCI UTAMA VISUAL: Membungkus seluruh halaman dengan Center dan Box Constraints
    // Ini memaksa aplikasi berbentuk HP tegak di tengah layar monitor laptop Anda secara otomatis
    return Scaffold(
      backgroundColor: const Color(0xFF020204), // Latar luar hitam pekat
      body: Center(
        child: Container(
          width: 420, // Mengunci lebar setara layar handphone premium
          height: double.infinity,
          decoration: const BoxDecoration(
            color: Color(0xFF0B0B0E), // Warna latar belakang aplikasi sesuai Figma
            border: Border(
              left: BorderSide(color: Color(0xFF232330), width: 1),
              right: BorderSide(color: Color(0xFF232330), width: 1),
            ),
          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              title: const Text('PaceTune Active Screen', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 18)),
              backgroundColor: const Color(0xFF16161F),
              elevation: 0,
              automaticallyImplyLeading: false,
            ),
            body: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Indikator Lingkaran Detak Jantung Besar Sesuai Figma
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 35, horizontal: 20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF16161F),
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: isSafe ? const Color(0xFF1DB954) : const Color(0xFFFF3B30), width: 2.5),
                    ),
                    child: Column(
                      children: [
                        Text(
                          '${workoutProvider.currentHeartRate}',
                          style: TextStyle(
                            fontSize: 72,
                            fontWeight: FontWeight.w900,
                            color: isSafe ? const Color(0xFF1DB954) : const Color(0xFFFF3B30),
                            letterSpacing: -1,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          workoutProvider.currentZone.toUpperCase(),
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: isSafe ? const Color(0xFF1DB954) : const Color(0xFFFF3B30), letterSpacing: 0.5),
                        ),
                        const SizedBox(height: 8),
                        const Text('Target Stabil: 120-140 BPM', style: TextStyle(color: Color(0xFF8E8E93), fontSize: 11, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),

                  // Grid Dua Kolom untuk Durasi, Jarak, dan Pace
                  Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(color: const Color(0xFF1F1F2E), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFF2C2C3E))),
                              child: Column(
                                children: [
                                  const Text('DURASI', style: TextStyle(color: Color(0xFF8E8E93), fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1)),
                                  const SizedBox(height: 8),
                                  Text(_formatDuration(workoutProvider.elapsedSeconds), style: const TextStyle(fontSize: 26, fontStyle: FontStyle.italic, fontWeight: FontWeight.w900, color: Colors.white)),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(color: const Color(0xFF1F1F2E), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFF2C2C3E))),
                              child: Column(
                                children: [
                                  const Text('PACE SEKARANG', style: TextStyle(color: Color(0xFF8E8E93), fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1)),
                                  const SizedBox(height: 8),
                                  Text(workoutProvider.currentPace, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white)),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      // Card Lebar untuk Jarak Tempuh
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(color: const Color(0xFF1F1F2E), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFF2C2C3E))),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('TOTAL JARAK TEMPUH: ', style: TextStyle(color: Color(0xFF8E8E93), fontSize: 12, fontWeight: FontWeight.bold)),
                            Text('${workoutProvider.distanceKm.toStringAsFixed(2)} KM', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Color(0xFF1DB954))),
                          ],
                        ),
                      ),
                    ],
                  ),

                  // Kotak Player Musik di Bagian Bawah
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1F1F2E),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: const Color(0xFF2C2C3E)),
                    ),
                    child: Column(
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            if (!workoutProvider.isActive) {
                              workoutProvider.startWorkout();
                            } else {
                              workoutProvider.stopWorkout("Lari Pagi Rifki Maulana");
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: workoutProvider.isActive ? const Color(0xFFFF3B30) : const Color(0xFF1DB954),
                            foregroundColor: workoutProvider.isActive ? Colors.white : Colors.black,
                            minimumSize: const Size(double.infinity, 54),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(27)),
                            elevation: 4,
                          ),
                          child: Text(
                            workoutProvider.isActive ? '⏸ JEDA LATIHAN / SELESAI' : '▶ MULAI LATIHAN',
                            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, letterSpacing: 0.5),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(workoutProvider.trackTitle, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: -0.5)),
                        const SizedBox(height: 4),
                        Text(workoutProvider.artistName, style: const TextStyle(color: Color(0xFF8E8E93), fontSize: 14, fontWeight: FontWeight.w500)),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(color: const Color(0xFF0B0B0E), borderRadius: BorderRadius.circular(30)),
                          child: Text(
                            'SMART-BPM ACTIVE: ${workoutProvider.musicBpm} BPM',
                            style: const TextStyle(color: Color(0xFF1DB954), fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
