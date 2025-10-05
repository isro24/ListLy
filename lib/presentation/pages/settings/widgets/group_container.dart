import 'package:flutter/material.dart';
import 'package:listly/core/constants/colors.dart';

class GroupContainer extends StatelessWidget {
  final List<Widget> children;

  const GroupContainer({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(10),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }
}
