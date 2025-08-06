class AIResponse {
  final String summary;
  final String priority;
  final String helpfulNotes;
  final List<String> relatedSkills;

  AIResponse({
    required this.summary,
    required this.priority,
    required this.helpfulNotes,
    required this.relatedSkills,
  });

  factory AIResponse.fromJson(Map<String, dynamic> json) {
    return AIResponse(
      summary: json['summary'] ?? '',
      priority: json['priority'] ?? '',
      helpfulNotes: json['helpfulNotes'] ?? '',
      relatedSkills: List<String>.from(json['relatedSkills'] ?? []),
    );
  }

  @override
  String toString() {
    return '''
      Summary:
      $summary
      
      Priority:
      ${priority.toUpperCase()}
      
      Helpful Notes:
      $helpfulNotes
      
      Related Skills:
      ${relatedSkills.join(', ')}
      ''';
  }
}
