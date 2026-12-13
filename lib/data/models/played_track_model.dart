class PlayedTrackModel {
  final int? id;
  final String sessionId;
  final String trackTitle;
  final String artistName;
  final int trackBpm;
  final int userBpmAtTrack;

  PlayedTrackModel({
    this.id,
    required this.sessionId,
    required this.trackTitle,
    required this.artistName,
    required this.trackBpm,
    required this.userBpmAtTrack,
  });

  factory PlayedTrackModel.fromMap(Map<String, dynamic> map) {
    return PlayedTrackModel(
      id: map['id'],
      sessionId: map['session_id'] ?? '',
      trackTitle: map['track_title'] ?? '',
      artistName: map['artist_name'] ?? '',
      trackBpm: map['track_bpm'] ?? 0,
      userBpmAtTrack: map['user_bpm_at_track'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'session_id': sessionId,
      'track_title': trackTitle,
      'artist_name': artistName,
      'track_bpm': trackBpm,
      'user_bpm_at_track': userBpmAtTrack,
    };
  }
}
