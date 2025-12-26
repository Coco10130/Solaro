class CosmicTipsEntity {
  final String key;
  final String title;
  final String tip;

  CosmicTipsEntity({required this.key, required this.title, required this.tip});

  factory CosmicTipsEntity.fallback() {
    return CosmicTipsEntity(
      key: 'loading',
      title: 'Loading...',
      tip: 'Loading cosmic tips...',
    );
  }
}
