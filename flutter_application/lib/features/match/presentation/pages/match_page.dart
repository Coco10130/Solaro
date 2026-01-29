import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:flutter_application/features/match/presentation/widgets/partner_details.dart';
import 'package:flutter_application/features/match/presentation/widgets/quick_add.dart';
import 'package:flutter_application/features/match/presentation/widgets/relationship_type.dart';
import 'package:flutter_application/features/match/presentation/widgets/upload_picture.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../widgets/match_header.dart';

class MatchPage extends StatelessWidget {
  const MatchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: MatchHeader()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: UploadPicture()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: RelationshipType()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: PartnerDetails()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: QuickAdd()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: _buildPrimaryButton()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _buildPrimaryButton() {
    return PrimaryButton(
      label: 'Calculate Synergy',
      onTap: () {},
      icon: Icon(PhosphorIconsRegular.sparkle, color: Colors.amber, size: 20),
    );
  }
}
