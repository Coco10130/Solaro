import 'package:flutter/material.dart';

import '../../../personalization/presentation/bloc/place/place_state.dart';
import '../bloc/match_details/match_details_state.dart';
import 'match_form_section.dart';
import 'section_title_quick_add.dart';

class PartnerDetails extends StatelessWidget {
  final MatchDetailsState matchDetailsState;
  final PlaceState placeState;

  const PartnerDetails({
    super.key,
    required this.matchDetailsState,
    required this.placeState,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitleQuickAdd(title: "partner details"),
        const SizedBox(height: 16),
        MatchFormSection(
          matchDetailsState: matchDetailsState,
          placeState: placeState,
        ),
      ],
    );
  }
}
