import 'package:flutter/material.dart';
import 'package:listly/core/constants/colors.dart';

class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool centerTitle;
  final List<Widget>? actions;
  final Widget? leading;
  final Color? backgroundColor;
  final bool dimmed;

  const MainAppBar({
    super.key,
    required this.title,
    this.centerTitle = false,
    this.actions,
    this.leading,
    this.backgroundColor,
    this.dimmed = false,
  });

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity( 
    duration: const Duration(milliseconds: 250), 
    curve: Curves.easeInOut,
      opacity: dimmed ? 0.5 : 1.0,
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor ?? AppColors.blue,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(20),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: SafeArea(
          bottom: false,
          child: Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                if (leading != null) ...[
                  leading!,
                  const SizedBox(width: 12),
                ],
                if (centerTitle) const Spacer(),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 22,
                      color: AppColors.white,
                      letterSpacing: -0.3,
                    ),
                  ),
                ),
                if (centerTitle) const Spacer(),
                if (actions != null)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: actions!
                        .map((action) => Padding(
                              padding: const EdgeInsets.only(left: 6),
                              child: _modernActionButton(action),
                            ))
                        .toList(),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Widget _modernActionButton(Widget action) {
    if (action is IconButton) {
      return Material(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: action.onPressed,
          child: SizedBox(
            width: 40,
            height: 40,
            child: Center(
              child: IconTheme(
                data: const IconThemeData(size: 20, color: Color(0xFF374151)),
                child: action.icon,
              ),
            ),
          ),
        ),
      );
    }
    return action;
  }
}
