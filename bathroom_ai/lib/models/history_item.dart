class HistoryItem {
  final String id;
  final String styleId;
  final String materialId;
  final String fixtureId;
  final double lightingTemp;
  final int ambienceLevel;
  final DateTime timestamp;
  final String resultImageUrl;

  const HistoryItem({
    required this.id,
    required this.styleId,
    required this.materialId,
    required this.fixtureId,
    required this.lightingTemp,
    required this.ambienceLevel,
    required this.timestamp,
    required this.resultImageUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'styleId': styleId,
      'materialId': materialId,
      'fixtureId': fixtureId,
      'lightingTemp': lightingTemp,
      'ambienceLevel': ambienceLevel,
      'timestamp': timestamp.toIso8601String(),
      'resultImageUrl': resultImageUrl,
    };
  }

  factory HistoryItem.fromJson(Map<String, dynamic> json) {
    return HistoryItem(
      id: json['id'],
      styleId: json['styleId'],
      materialId: json['materialId'],
      fixtureId: json['fixtureId'],
      lightingTemp: (json['lightingTemp'] as num).toDouble(),
      ambienceLevel: json['ambienceLevel'],
      timestamp: DateTime.parse(json['timestamp']),
      resultImageUrl: json['resultImageUrl'],
    );
  }
}
