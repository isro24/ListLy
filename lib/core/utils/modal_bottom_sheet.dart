import 'package:flutter/material.dart';
import 'package:listly/core/constants/colors.dart';

class ModalBottomSheetOption<T> {
  final IconData? icon;
  final Color? iconColor;
  final String title;
  final String? subtitle;
  final T value;

  ModalBottomSheetOption({
    this.icon,
    this.iconColor,
    required this.title,
    this.subtitle,
    required this.value,
  });
}

Future<T?> showCustomModalBottomSheet<T>({
  required BuildContext context,
  required String title,
  required List<ModalBottomSheetOption<T>> options,
}) {
  final bottomInsets = MediaQuery.of(context).viewInsets.bottom;

  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    useRootNavigator: true,
    transitionAnimationController: AnimationController(
      vsync: Navigator.of(context),
      duration: const Duration(milliseconds: 3000), 
    ),
    builder: (_) {
      return Padding(
        padding: EdgeInsets.only(bottom: bottomInsets),
        child: SlideUpModalContent(
          title: title,
          options: options,
        ),
      );
    },
  );
}

class SlideUpModalContent<T> extends StatefulWidget {
  final String title;
  final List<ModalBottomSheetOption<T>> options;

  const SlideUpModalContent({
    super.key,
    required this.title,
    required this.options,
  });

  @override
  State<SlideUpModalContent> createState() => _SlideUpModalContentState<T>();
}

class _SlideUpModalContentState<T> extends State<SlideUpModalContent<T>>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _offsetAnimation = Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _offsetAnimation,
      child: Container(
        padding: const EdgeInsets.only(top: 12, bottom: 74),
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Text(
              widget.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
           ...widget.options.map((option) => ListTile(
              contentPadding: const EdgeInsets.symmetric(vertical: 4, horizontal: 24),
              
              leading: option.icon != null
                  ? Icon(option.icon, color: option.iconColor ?? Colors.black, size: 28)
                  : option.subtitle != null
                      ? Text(option.subtitle!, style: const TextStyle(fontSize: 28))
                      : null,
              
              title: Text(option.title, style: const TextStyle(fontWeight: FontWeight.w500)),

              subtitle: option.icon != null
                  ? (option.subtitle != null ? Text(option.subtitle!) : null)
                  : null,

              onTap: () {
                Navigator.of(context, rootNavigator: true).pop(option.value);
              },
            )),
          ],
        ),
      ),
    );
  }
}
