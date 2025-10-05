import 'dart:async';
import 'package:flutter/material.dart';


OverlayEntry? _currentOverlayEntry;
AnimationController? _currentAnimationController;

enum SnackBarType { success, error, info, pending }

void showAppSnackBar({
  required BuildContext context,
  required String message,
  SnackBarType type = SnackBarType.info,
  Duration duration = const Duration(seconds: 1),
  double bottomOffset = 16.0,
}) {

  unawaited(dismissAppSnackBar());

  final controller = AnimationController(
    duration: const Duration(milliseconds: 350),
    vsync: Navigator.of(context), 
  );
  _currentAnimationController = controller;

  void onDismiss() {
    if (_currentOverlayEntry != null) {
      _currentOverlayEntry?.remove();
      _currentOverlayEntry = null;
      _currentAnimationController = null;
    }
  }

  _currentOverlayEntry = OverlayEntry(
    builder: (context) {
      return Positioned(
        left: 16,
        right: 16,
        bottom: bottomOffset,
        child: _ModernSnackBar(
          message: message,
          type: type,
          displayDuration: duration,
          onDismiss: onDismiss,
          animationController: controller,
        ),
      );
    },
  );

  Overlay.of(context).insert(_currentOverlayEntry!);
}

Future<void> dismissAppSnackBar() async {
  if (_currentAnimationController != null && _currentOverlayEntry != null) {
    await _currentAnimationController?.reverse();
    _currentOverlayEntry?.remove();
    _currentOverlayEntry = null;
    _currentAnimationController = null;
  }
}

class _ModernSnackBar extends StatefulWidget {
  final String message;
  final SnackBarType type;
  final Duration displayDuration;
  final VoidCallback onDismiss;
  final AnimationController animationController;

  const _ModernSnackBar({
    required this.message,
    required this.type,
    required this.displayDuration,
    required this.onDismiss,
    required this.animationController,
  });

  @override
  State<_ModernSnackBar> createState() => _ModernSnackBarState();
}

class _ModernSnackBarState extends State<_ModernSnackBar> {
  late Animation<Offset> _slideAnimation;
  Timer? _dismissTimer;

  @override
  void initState() {
    super.initState();

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: widget.animationController,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    ));

    widget.animationController.forward();

    _dismissTimer = Timer(widget.displayDuration, _dismiss);
  }

  void _dismiss() {
    if (mounted) {
      _dismissTimer?.cancel();
      widget.animationController.reverse().then((_) {
        widget.onDismiss();
      });
    }
  }

  @override
  void dispose() {
    _dismissTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final baseColor = {
      SnackBarType.success: const Color(0xFF28a745),
      SnackBarType.error: const Color(0xFFdc3545),
      SnackBarType.info: const Color(0xFF17a2b8),
      SnackBarType.pending: const Color(0xFF6c757d),
    }[widget.type]!;

    final icon = {
      SnackBarType.success: Icons.check_circle_rounded,
      SnackBarType.error: Icons.error_rounded,
      SnackBarType.info: Icons.info_rounded,
      SnackBarType.pending: Icons.hourglass_empty_rounded,
    }[widget.type]!;

    return Dismissible(
      key: UniqueKey(),
      direction: DismissDirection.down,
      onDismissed: (_) => _dismiss(),
      child: SlideTransition(
        position: _slideAnimation,
        child: FadeTransition(
          opacity: widget.animationController,
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: baseColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(icon, color: Colors.white, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.message,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _dismiss,
                    child: Container(
                      color: Colors.transparent, 
                      padding: const EdgeInsets.all(4.0),
                      child: const Icon(Icons.close, color: Colors.white, size: 20),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}