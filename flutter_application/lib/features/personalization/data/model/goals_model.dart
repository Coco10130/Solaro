class GoalsModel {
  final int id;
  final String emoji;
  final String text;

  GoalsModel({required this.id, required this.emoji, required this.text});

  GoalsModel toEntity() {
    return GoalsModel(id: id, emoji: emoji, text: text);
  }
}

final List<GoalsModel> goalsList = [
  GoalsModel(id: 1, emoji: '✨', text: 'Discover my true personality traits'),
  GoalsModel(id: 2, emoji: '🌙', text: 'Connect with my moon sign energy'),
  GoalsModel(id: 3, emoji: '♈', text: 'Understand my zodiac compatibility'),
  GoalsModel(id: 4, emoji: '🔮', text: 'Learn about daily horoscope guidance'),
  GoalsModel(
    id: 5,
    emoji: '🌟',
    text: 'Manifest my personal goals through astrology',
  ),
  GoalsModel(
    id: 6,
    emoji: '💫',
    text: 'Explore spiritual growth and meditation',
  ),
  GoalsModel(
    id: 7,
    emoji: '🪐',
    text: 'Track planetary movements and retrogrades',
  ),
  GoalsModel(id: 8, emoji: '💖', text: 'Improve relationships with my partner'),
];
