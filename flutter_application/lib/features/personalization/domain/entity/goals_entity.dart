class GoalsEntity {
  final int id;
  final String emoji;
  final String text;

  GoalsEntity({required this.id, required this.emoji, required this.text});

  static  List<GoalsEntity> goalsList = [
    GoalsEntity(id: 1, emoji: '✨', text: 'Discover my true personality traits'),
    GoalsEntity(id: 2, emoji: '🌙', text: 'Connect with my moon sign energy'),
    GoalsEntity(id: 3, emoji: '♈', text: 'Understand my zodiac compatibility'),
    GoalsEntity(
      id: 4,
      emoji: '🔮',
      text: 'Learn about daily horoscope guidance',
    ),
    GoalsEntity(
      id: 5,
      emoji: '🌟',
      text: 'Manifest my personal goals through astrology',
    ),
    GoalsEntity(
      id: 6,
      emoji: '💫',
      text: 'Explore spiritual growth and meditation',
    ),
    GoalsEntity(
      id: 7,
      emoji: '🪐',
      text: 'Track planetary movements and retrogrades',
    ),
    GoalsEntity(
      id: 8,
      emoji: '💖',
      text: 'Improve relationships with my partner',
    ),
  ];
}
