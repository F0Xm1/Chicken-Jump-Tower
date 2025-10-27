class ScoreEntry {
  final String username;
  final int score;
  final String? avatarPath;

  ScoreEntry({required this.username, required this.score, this.avatarPath,});

  Map<String, dynamic> toJson() => {
    'username': username,
    'score': score,
    'avatarPath': avatarPath,
  };

  factory ScoreEntry.fromJson(Map<String, dynamic> json) {
    return ScoreEntry(
      username: json['username'] as String? ?? 'Unknown',
      score: (json['score'] as num?)?.toInt() ?? 0,
      avatarPath: json['avatarPath'] as String?,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ScoreEntry &&
          runtimeType == other.runtimeType &&
          username == other.username &&
          score == other.score;

  @override
  int get hashCode => username.hashCode ^ score.hashCode;
}
