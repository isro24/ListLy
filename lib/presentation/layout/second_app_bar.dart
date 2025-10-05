import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:listly/core/constants/colors.dart';

class SecondAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool centerTitle;
  final List<Widget>? actions;
  final Color? backgroundColor;

  const SecondAppBar({
    super.key,
    required this.title,
    this.centerTitle = false,
    this.actions,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? AppColors.blue,
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20,
          color: Colors.white,
        ),
      ),
      centerTitle: centerTitle,
      elevation: 4.0, 
      shadowColor: Colors.white,
      leading: Navigator.canPop(context) 
        ? IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
            onPressed: () => context.pop(),
          ) 
        : null,
      
      automaticallyImplyLeading: false, 

      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight); 
}