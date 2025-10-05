import 'package:flutter/material.dart';
import 'package:listly/core/constants/colors.dart';

class PinKeypad extends StatelessWidget {
  final void Function(String) onNumberPressed;
  final VoidCallback onDeletePressed;

  const PinKeypad({
    super.key,
    required this.onNumberPressed,
    required this.onDeletePressed,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 1.5,
      ),
      itemCount: 12,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        if (index == 9) return const SizedBox.shrink();
        if (index == 11) {
          return TextButton(
            onPressed: onDeletePressed,
            child: const Icon(Icons.backspace_outlined,
                size: 30, color: Colors.black87),
          );
        }

        final number = (index == 10) ? '0' : (index + 1).toString();
        return TextButton(
          onPressed: () => onNumberPressed(number),
          child: Text(
            number,
            style: const TextStyle(fontSize: 32, color: Colors.black87),
          ),
        );
      },
    );
  }
}
