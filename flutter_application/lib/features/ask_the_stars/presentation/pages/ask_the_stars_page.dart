import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/di/dependency_injection.dart';
import '../../../../core/presentation/ui/loading/custom_shimmer.dart';
import '../../../../core/presentation/ui/galaxy_background.dart';
import '../../../home/presentation/widgets/ask_the_stars.dart';
import '../../domain/entity/ask_the_stars_entity.dart';
import '../bloc/get_history/get_history_bloc.dart';
import '../bloc/get_history/get_history_event.dart';
import '../bloc/get_history/get_history_state.dart';
import '../bloc/send_message/send_message_bloc.dart';
import '../bloc/send_message/send_message_event.dart';
import '../bloc/send_message/send_message_state.dart';
import '../widgets/ask_the_star_empty_state.dart';
import '../widgets/ask_the_stars_header.dart';
import '../widgets/chat_list.dart';

class ChatMessage {
  final String text;
  final bool isUser;
  final bool isError;

  ChatMessage({required this.text, required this.isUser, this.isError = false});
}

class AskTheStarsPage extends StatefulWidget {
  const AskTheStarsPage({super.key});

  @override
  State<AskTheStarsPage> createState() => _AskTheStarsPageState();
}

class _AskTheStarsPageState extends State<AskTheStarsPage> {
  final _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _addMessage(String text, {required bool isUser, bool isError = false}) {
    setState(
      () => _messages.add(
        ChatMessage(text: text, isUser: isUser, isError: isError),
      ),
    );
    _scrollToBottom();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<SendMessageBloc>()),
        BlocProvider(create: (_) => getIt<GetHistoryBloc>()..add(GetHistory())),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<GetHistoryBloc, GetHistoryState>(
            listener: _getHistoryListener,
          ),
          BlocListener<SendMessageBloc, SendMessageState>(
            listener: _sendMessageListener,
          ),
        ],
        child: BlocBuilder<SendMessageBloc, SendMessageState>(
          builder: (context, state) {
            final isLoading = state.status == SendMessageStateStatus.loading;
            return Scaffold(
              body: GalaxyBackground(
                child: Stack(
                  children: [
                    SafeArea(
                      top: false,
                      bottom: false,
                      child: _buildBody(context, isLoading),
                    ),
                    Positioned(
                      right: 0,
                      left: 0,
                      bottom: 0,
                      child: _gradient(context),
                    ),
                    _buildAskContainer(context, isLoading),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _getHistoryListener(BuildContext context, GetHistoryState state) {
    if (state.status != GetHistoryStateStatus.success) return;
    setState(() {
      _messages
        ..clear()
        ..addAll(
          state.entity?.reversed
                  .expand(
                    (h) => [
                      ChatMessage(text: h.question ?? '', isUser: true),
                      ChatMessage(text: h.insight ?? '', isUser: false),
                    ],
                  )
                  .toList() ??
              [],
        );
    });
    _scrollToBottom();
  }

  void _sendMessageListener(BuildContext context, SendMessageState state) {
    if (state.status == SendMessageStateStatus.success) {
      _addMessage(state.response?.insight ?? '', isUser: false);
    }
    if (state.status == SendMessageStateStatus.failure) {
      // if (_messages.isNotEmpty && _messages.last.isUser) {
      //   setState(() => _messages.removeLast());
      // }
      _addMessage(
        state.errorMessage ??
            'The cosmos could not process that. Please try a different question.',
        isUser: false,
        isError: true, // flag to style it differently
      );
    }
  }

  Widget _buildBody(BuildContext context, bool isLoading) {
    return Column(
      children: [
        Container(
          height: MediaQuery.of(context).padding.top,
          decoration: BoxDecoration(color: Theme.of(context).cardColor),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 8,
                offset: const Offset(0, 8),
              ),
            ],
            border: Border(
              bottom: BorderSide(color: Theme.of(context).dividerColor),
            ),
          ),
          child: AskTheStarsHeader(),
        ),
        Expanded(child: _buildContent(context, isLoading)),
      ],
    );
  }

  Widget _buildContent(BuildContext context, bool isLoading) {
    return BlocBuilder<GetHistoryBloc, GetHistoryState>(
      builder: (context, historyState) {
        if (historyState.status == GetHistoryStateStatus.loading) {
          return _buildHistoryLoading(context);
        }
        if (_messages.isEmpty && !isLoading) {
          return AskTheStarEmptyState(
            onSubmit: (question) {
              _addMessage(question, isUser: true);
              context.read<SendMessageBloc>().add(
                AskEvent(
                  request: AskTheStarsEntity(
                    message: question,
                    timezone: "Asia/Manila",
                  ),
                ),
              );
            },
          );
        }
        return ChatList(
          scrollController: _scrollController,
          messages: _messages,
          isLoading: isLoading,
        );
      },
    );
  }

  Widget _buildHistoryLoading(BuildContext context) {
    return ListView.separated(
      reverse: true,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: 6,
      separatorBuilder: (_, _) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final isUser = index.isOdd;
        return Align(
          alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
          child: _buildShimmerBubble(context, isUser: isUser),
        );
      },
    );
  }

  Widget _buildShimmerBubble(BuildContext context, {required bool isUser}) {
    return Container(
      width: isUser ? 180 : 240,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomShimmer(width: isUser ? 120 : 200, height: 12, radius: 12),
          const SizedBox(height: 8),
          CustomShimmer(width: isUser ? 100 : 180, height: 12, radius: 12),
        ],
      ),
    );
  }

  Widget _gradient(BuildContext context) {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Theme.of(context).colorScheme.primary.withValues(alpha: 0),
            Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
            // Colors.black.withValues(alpha: 0),
            // Colors.black.withValues(alpha: 0.6),
          ],
        ),
      ),
    );
  }

  Widget _buildAskContainer(BuildContext context, bool isLoading) {
    return Positioned(
      bottom: 16,
      left: 16,
      right: 16,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _messages.isNotEmpty
              ? AskTheStarEmptyState(
                  isHorizontal: true,
                  onSubmit: (question) {
                    _addMessage(question, isUser: true);
                    context.read<SendMessageBloc>().add(
                      AskEvent(
                        request: AskTheStarsEntity(
                          message: question,
                          timezone: "Asia/Manila",
                        ),
                      ),
                    );
                  },
                )
              : const SizedBox.shrink(),
          const SizedBox(height: 12),
          AskTheStars(
            asInput: true,
            isLoading: isLoading,
            onSubmit: (question) {
              _addMessage(question, isUser: true);
              context.read<SendMessageBloc>().add(
                AskEvent(
                  request: AskTheStarsEntity(
                    message: question,
                    timezone: "Asia/Manila",
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
