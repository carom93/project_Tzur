class StudyResponse {
  const StudyResponse({
    required this.title,
    required this.answer,
    required this.evidence,
    required this.context,
    required this.declaration,
    required this.confidence,
  });

  final String title;
  final String answer;
  final List<String> evidence;
  final String context;
  final String declaration;
  final ConfidenceLevel confidence;
}

enum ConfidenceLevel {
  high,
  moderate,
  low,
}

extension ConfidenceLevelLabel on ConfidenceLevel {
  String get label => switch (this) {
        ConfidenceLevel.high => 'Alta',
        ConfidenceLevel.moderate => 'Moderada',
        ConfidenceLevel.low => 'Baja',
      };
}
