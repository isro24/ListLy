import 'package:flutter/material.dart';

class EnhancedListTile extends StatefulWidget { 
  final IconData leading;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final bool showArrow;
  final Color? iconColor;
  final Color? titleColor;

  const EnhancedListTile({
    super.key,
    required this.leading,
    required this.title,
    this.subtitle,
    this.onTap,
    this.showArrow = false,
    this.iconColor,
    this.titleColor,
  });

  @override
  State<EnhancedListTile> createState() => _EnhancedListTileState();
}

class _EnhancedListTileState extends State<EnhancedListTile> {
  bool _isPressed = false;

  Future<void> _handleTap() async {
    if (widget.onTap == null) return;

    setState(() => _isPressed = true);
    await Future.delayed(const Duration(milliseconds: 150));
    widget.onTap!();
    await Future.delayed(const Duration(milliseconds: 200));
    if (mounted) {
      setState(() => _isPressed = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      duration: const Duration(milliseconds: 150),
      scale: _isPressed ? 0.98 : 1.0, 
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          splashColor: Colors.transparent,
          highlightColor: Theme.of(context).highlightColor.withAlpha(38),
          splashFactory: NoSplash.splashFactory,
          onTap: _handleTap,
          onHighlightChanged: (isPressed) {
            setState(() {
              _isPressed = isPressed;
            });
          },
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: (widget.iconColor ?? Colors.blue).withAlpha(26),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                widget.leading,
                color: widget.iconColor ?? Colors.blue,
                size: 22,
              ),
            ),
            title: Text(
              widget.title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: widget.titleColor,
              ),
            ),
            subtitle: widget.subtitle != null
                ? Text(
                    widget.subtitle!,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                    ),
                  )
                : null,
            trailing: widget.showArrow
                ? Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400])
                : null,
          ),
        ),
      ),
    );
  }
}