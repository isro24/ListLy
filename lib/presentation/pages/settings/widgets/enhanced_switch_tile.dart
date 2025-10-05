import 'package:flutter/material.dart';

class EnhancedSwitchTile extends StatefulWidget {
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final IconData icon;
  final Color? activeColor;

  const EnhancedSwitchTile({
    super.key,
    required this.title,
    this.subtitle,
    required this.value,
    this.onChanged,
    required this.icon,
    this.activeColor,
  });

  @override
  State<EnhancedSwitchTile> createState() => _EnhancedSwitchTileState();
}

class _EnhancedSwitchTileState extends State<EnhancedSwitchTile> {
  bool _isPressed = false;

  Future<void> _handleOnChanged() async {
    if (widget.onChanged == null) return;

    setState(() => _isPressed = true);

    await Future.delayed(const Duration(milliseconds: 150));

    widget.onChanged!(!widget.value);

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
          borderRadius: BorderRadius.circular(16),
          onTap: _handleOnChanged,
          onHighlightChanged: (isPressed) {
            setState(() {
              _isPressed = isPressed;
            });
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: (widget.activeColor ?? Colors.green).withAlpha(26),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(widget.icon, color: widget.activeColor ?? Colors.green, size: 22),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      if (widget.subtitle != null && widget.subtitle!.isNotEmpty)
                        Text(
                          widget.subtitle!,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                        ),
                    ],
                  ),
                ),
                Switch(
                  value: widget.value,
                  activeColor: widget.activeColor,
                  onChanged: widget.onChanged == null ? null : (_) => _handleOnChanged(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}