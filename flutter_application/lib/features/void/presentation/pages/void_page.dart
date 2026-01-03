import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/features/void/presentation/pages/love_page.dart';
import 'package:flutter_application/features/void/presentation/pages/self_page.dart';
import 'package:flutter_application/features/void/presentation/pages/social_page.dart';
import 'package:flutter_application/features/void/presentation/pages/work_page.dart';
import 'package:flutter_application/features/void/presentation/widgets/input_message.dart';
import 'package:flutter_application/features/void/presentation/widgets/void_tab_bar.dart';

class VoidPage extends StatefulWidget {
  const VoidPage({super.key});

  @override
  State<VoidPage> createState() => _VoidPageState();
}

class _VoidPageState extends State<VoidPage> with TickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Background(
      type: BackgroundType.secondary,
      bottomSafeArea: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(height: 24),
            Header(title: 'Void', isNotification: true),
            const SizedBox(height: 16),
            SizedBox(height: 45, child: VoidTabBar(controller: _tabController)),
            const SizedBox(height: 16),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                physics: const BouncingScrollPhysics(),
                children: const [
                  SelfPage(),
                  LovePage(),
                  SocialPage(),
                  WorkPage(),
                ],
              ),
            ),
            const SizedBox(height: 24),
            InputMessage(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
