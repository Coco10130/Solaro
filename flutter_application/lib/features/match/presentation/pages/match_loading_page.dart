import 'package:flutter/material.dart';
import 'package:flutter_application/features/match/domain/entity/match_entity.dart';

class MatchLoadingPage extends StatelessWidget {
  final MatchEntity matchEntity;

  const MatchLoadingPage({super.key, required this.matchEntity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 24),
            Text(
              matchEntity.personBImage,
              style: TextStyle(fontSize: 24, color: Colors.black),
            ),
            const SizedBox(height: 24),
            Text(
              matchEntity.relationshipType,
              style: TextStyle(fontSize: 24, color: Colors.black),
            ),
            const SizedBox(height: 24),
            Text(
              matchEntity.personB.name ?? "",
              style: TextStyle(fontSize: 24, color: Colors.black),
            ),
            const SizedBox(height: 24),
            Text(
              matchEntity.personB.birthDate ?? "",
              style: TextStyle(fontSize: 24, color: Colors.black),
            ),
            const SizedBox(height: 24),
            Text(
              matchEntity.personB.birthTime ?? "",
              style: TextStyle(fontSize: 24, color: Colors.black),
            ),
            const SizedBox(height: 24),
            Text(
              matchEntity.personB.birthPlace ?? "",
              style: TextStyle(fontSize: 24, color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
