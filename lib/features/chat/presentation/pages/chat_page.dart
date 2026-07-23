import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import '../../domain/entities/chat_message.dart';
import '../cubit/chat_cubit.dart';
import '../cubit/chat_state.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ChatCubit>()..loadMessages(),
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: Column(
            children: [
              Text(
                'help_center.contact_support'.tr(),
                style: TextStyle(
                  fontSize: ResponsiveHelper.fontSize(16),
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: ResponsiveHelper.radius(7),
                    height: ResponsiveHelper.radius(7),
                    decoration: const BoxDecoration(
                      color: Color(0xFF4CAF50),
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: ResponsiveHelper.width(6)),
                  Text(
                    'chat.online'.tr(),
                    style: TextStyle(
                      fontSize: ResponsiveHelper.fontSize(11),
                      color: const Color(0xFF4CAF50),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
          centerTitle: true,
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          elevation: 0,
        ),
        body: Builder(
          builder: (context) => Column(
            children: [
              Expanded(
                child: BlocBuilder<ChatCubit, ChatState>(
                  builder: (context, state) {
                    if (state is ChatLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is ChatError) {
                      return Center(
                        child: Padding(
                          padding: ResponsiveHelper.padding(all: 24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.error_outline_rounded,
                                color: Theme.of(
                                  context,
                                ).colorScheme.error.withValues(alpha: 0.5),
                                size: ResponsiveHelper.radius(48),
                              ),
                              SizedBox(height: ResponsiveHelper.height(16)),
                              Text(
                                "${'errors.general_error'.tr()}: ${state.message}",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Theme.of(context).hintColor,
                                  fontSize: ResponsiveHelper.fontSize(13),
                                ),
                              ),
                              SizedBox(height: ResponsiveHelper.height(12)),
                              TextButton.icon(
                                onPressed: () =>
                                    context.read<ChatCubit>().loadMessages(),
                                icon: const Icon(Icons.refresh),
                                label: Text('common.retry'.tr()),
                              ),
                            ],
                          ),
                        ),
                      );
                    } else if (state is ChatLoaded) {
                      final messages = state.messages;
                      if (messages.isEmpty) {
                        return Center(
                          child: Text(
                            'chat.no_messages'.tr(),
                            style: TextStyle(
                              color: Theme.of(context).hintColor,
                              fontSize: ResponsiveHelper.fontSize(14),
                            ),
                          ),
                        );
                      }
                      return ListView.builder(
                        controller: _scrollController,
                        reverse: true,
                        padding: EdgeInsets.only(
                          left: ResponsiveHelper.width(16),
                          right: ResponsiveHelper.width(16),
                          top: ResponsiveHelper.height(16),
                          bottom: ResponsiveHelper.height(8),
                        ),
                        itemCount: messages.length,
                        itemBuilder: (context, index) =>
                            _buildChatBubble(messages[index], index),
                      );
                    }
                    return Container();
                  },
                ),
              ),
              _buildMessageInput(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChatBubble(ChatMessage message, int index) {
    final bool isMe = message.isMe;
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.only(
          bottom: index == 0 ? 0 : ResponsiveHelper.height(12),
        ),
        padding: ResponsiveHelper.padding(horizontal: 16, vertical: 12),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.78,
        ),
        decoration: BoxDecoration(
          color: isMe
              ? theme.primaryColor
              : theme.cardColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(ResponsiveHelper.radius(24)),
            topRight: Radius.circular(ResponsiveHelper.radius(24)),
            bottomLeft: Radius.circular(
              isMe ? ResponsiveHelper.radius(24) : ResponsiveHelper.radius(4),
            ),
            bottomRight: Radius.circular(
              isMe ? ResponsiveHelper.radius(4) : ResponsiveHelper.radius(24),
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: (colorsExtension?.shadow ?? Colors.black).withValues(alpha: 0.03),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: isMe
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            Text(
              message.text,
              style: TextStyle(
                color: isMe
                    ? theme.colorScheme.onPrimary
                    : theme.textTheme.bodyLarge?.color,
                fontSize: ResponsiveHelper.fontSize(14),
                height: 1.4,
              ),
            ),
            SizedBox(height: ResponsiveHelper.height(6)),
            Text(
              DateFormat(
                'hh:mm a',
                context.locale.languageCode,
              ).format(message.createdAt),
              style: TextStyle(
                color: isMe ? theme.colorScheme.onPrimary.withValues(alpha: 0.7) : theme.hintColor,
                fontSize: ResponsiveHelper.fontSize(10),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageInput(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    return Container(
      padding: EdgeInsets.only(
        left: ResponsiveHelper.width(16),
        right: ResponsiveHelper.width(16),
        top: ResponsiveHelper.height(4),
        bottom: MediaQuery.of(context).padding.bottom > 0
            ? MediaQuery.of(context).padding.bottom +
                  ResponsiveHelper.height(12)
            : ResponsiveHelper.height(20),
      ),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
      ),
      child: Container(
        height: ResponsiveHelper.height(52),
        decoration: ShapeDecoration(
          color: theme.cardColor,
          shape: const StadiumBorder(),
          shadows: [
            BoxShadow(
              color: (colorsExtension?.shadow ?? Colors.black).withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            SizedBox(width: ResponsiveHelper.width(20)),
            Expanded(
              child: TextField(
                controller: _messageController,
                style: TextStyle(
                  fontSize: ResponsiveHelper.fontSize(14),
                  color: theme.textTheme.bodyLarge?.color,
                ),
                decoration: InputDecoration(
                  hintText: 'help_center.type_placeholder'.tr(),
                  border: InputBorder.none,
                  isDense: true,
                  hintStyle: TextStyle(
                    color: theme.hintColor.withValues(alpha: 0.5),
                  ),
                ),
                onSubmitted: (text) => _handleSend(context),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: GestureDetector(
                onTap: () => _handleSend(context),
                child: Container(
                  width: ResponsiveHelper.radius(44),
                  height: ResponsiveHelper.radius(44),
                  decoration: BoxDecoration(
                    color: theme.primaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.send_rounded,
                    color: theme.colorScheme.onPrimary,
                    size: ResponsiveHelper.radius(20),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleSend(BuildContext context) {
    final text = _messageController.text.trim();
    if (text.isNotEmpty) {
      context.read<ChatCubit>().sendMessage(text);
      _messageController.clear();
      Future.delayed(const Duration(milliseconds: 100), () {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            0,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      });
    }
  }
}
