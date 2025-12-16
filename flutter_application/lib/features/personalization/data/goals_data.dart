class GoalsData {
  final int id;
  final String emoji;
  final String text;

  GoalsData({required this.id, required this.emoji, required this.text});
}

final List<GoalsData> goalsList = [
  GoalsData(id: 1, emoji: '✨', text: 'Discover my true personality traits'),
  GoalsData(id: 2, emoji: '🌙', text: 'Connect with my moon sign energy'),
  GoalsData(id: 3, emoji: '♈', text: 'Understand my zodiac compatibility'),
  GoalsData(id: 4, emoji: '🔮', text: 'Learn about daily horoscope guidance'),
  GoalsData(
    id: 5,
    emoji: '🌟',
    text: 'Manifest my personal goals through astrology',
  ),
  GoalsData(
    id: 6,
    emoji: '💫',
    text: 'Explore spiritual growth and meditation',
  ),
  GoalsData(
    id: 7,
    emoji: '🪐',
    text: 'Track planetary movements and retrogrades',
  ),
  GoalsData(id: 8, emoji: '💖', text: 'Improve relationships with my partner'),
];
