import 'package:assignment/common/theme/app_colors.dart';
import 'package:assignment/common/theme/app_geometry.dart';
import 'package:assignment/common/widgets/custom_sized_boxes.dart';
import 'package:assignment/features/ask_ai/data/dummy_data.dart';
import 'package:assignment/features/ask_ai/widgets/action_card.dart';
import 'package:assignment/features/ask_ai/widgets/custom_chat_send_field.dart';
import 'package:assignment/features/ask_ai/widgets/simple_message_card.dart';
import 'package:flutter/material.dart';

class AskAiView extends StatelessWidget {
  const AskAiView({super.key});

  static const String path = '/ask-ai';
  static const String name = 'ask-ai';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: AppEdgeInsets.v10h20,
        child: Column(
          children: [
            /// Message list
            Expanded(
              child: ListView.separated(
                separatorBuilder: (context, index) => SBH10(),
                itemCount: dummyList.length,
                itemBuilder: (context, index) {
                  final chatType = dummyList[index].type;
                  switch (chatType) {
                    case ChatType.message:
                      return SimpleMessageCard(
                        content: dummyList[index].content,
                      );
                    case ChatType.actionCard:
                      return ActionCard(content: dummyList[index].content);
                    case ChatType.list:
                      return Container(color: AppColors.white);
                  }
                },
              ),
            ),
            //bottom send chat
            CustomChatSendField(),
            SBH10(),
          ],
        ),
      ),
    );
  }
}
