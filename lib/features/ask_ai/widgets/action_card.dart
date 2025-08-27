import 'package:assignment/common/theme/app_colors.dart';
import 'package:assignment/common/theme/app_font_size.dart';
import 'package:assignment/common/theme/app_geometry.dart';
import 'package:assignment/common/widgets/custom_text_widgets.dart';
import 'package:flutter/material.dart';

class ActionCard extends StatelessWidget {
  const ActionCard({super.key, required this.content});
  final String content;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: AppSize.size100),
      child: Row(
        spacing: AppSize.size10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage('https://picsum.photos/200/300'),
          ),
          Expanded(
            child: Container(
              padding: AppEdgeInsets.a10,
              decoration: BoxDecoration(color: AppColors.black),
              child: TextPop12W500(content, color: AppColors.white),
            ),
          ),
        ],
      ),
    );
  }
}
