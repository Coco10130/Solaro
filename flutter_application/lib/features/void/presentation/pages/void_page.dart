import 'package:flutter/material.dart';
import 'package:flutter_application/features/void/presentation/pages/love_page.dart';
import 'package:flutter_application/features/void/presentation/pages/self_page.dart';
import 'package:flutter_application/features/void/presentation/pages/social_page.dart';
import 'package:flutter_application/features/void/presentation/pages/work_page.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_gradients.dart';
import '../../../../core/ui/background.dart';
import '../../../../core/ui/card_background.dart';
import '../../../../core/ui/header.dart';
import '../widgets/custom_tab_bar.dart';

class VoidPage extends StatefulWidget {
  const VoidPage({super.key});

  @override
  State<VoidPage> createState() => _VoidPageState();
}

class _VoidPageState extends State<VoidPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  int _activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Background(
      type: BackgroundType.secondary,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 18),
        child: Column(
          children: [
            Header(title: 'Void', isNotification: true),
            const SizedBox(height: 24),
            CustomTabBar(
              tabs: ['Love', 'Social', 'Work', 'Self'],
              activeIndex: _activeIndex,
              onTabTap: (index) {
                setState(() {
                  _activeIndex = index;
                });
              },
            ),
            const SizedBox(height: 24),
            Expanded(child: _buildTabContent()),
            const SizedBox(height: 8),
            _sendMessage(),
          ],
        ),
      ),
    );
  }

  Widget _sendMessage() {
    return CardBackground(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 6, 6, 6),
        child: Row(
          children: [
            Expanded(
              child: TextFormField(
                style: TextStyle(color: AppColors.textPrimary, fontSize: 16),
                decoration: InputDecoration(
                  isDense: true,
                  hintText: 'Ask anything . . .',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: const BorderSide(color: Colors.transparent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: const BorderSide(color: Colors.transparent),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: AppGradients.primary,
              ),
              child: Icon(
                Icons.arrow_outward,
                color: AppColors.textPrimary,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_activeIndex) {
      case 0:
        return _loveTab();
      case 1:
        return _socialTab();
      case 2:
        return _workTab();
      case 3:
        return _selfTab();
      default:
        return Container();
    }
  }

  // Example tab content widgets:
  Widget _loveTab() => LovePage(scrollController: _scrollController);

  Widget _socialTab() => SocialPage(scrollController: _scrollController);

  Widget _workTab() => WorkPage(scrollController: _scrollController);

  Widget _selfTab() => SelfPage(scrollController: _scrollController);
}
