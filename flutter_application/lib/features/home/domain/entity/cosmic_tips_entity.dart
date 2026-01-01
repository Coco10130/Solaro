import 'package:equatable/equatable.dart';

class CosmicTipsEntity extends Equatable {
  final String key;
  final String title;
  final String tip;

  const CosmicTipsEntity({
    required this.key,
    required this.title,
    required this.tip,
  });

  @override
  List<Object?> get props => [key, title, tip];
}
