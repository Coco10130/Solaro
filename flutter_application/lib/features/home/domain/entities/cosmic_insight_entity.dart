class CosmicInsightEntity {
  final String message;
  final List<String> tags;

  CosmicInsightEntity({required this.message, required this.tags});

  factory CosmicInsightEntity.fallback() {
    return CosmicInsightEntity(message: 'Loading...', tags: []);
  }
}
