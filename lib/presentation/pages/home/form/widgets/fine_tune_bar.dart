import 'package:flutter/material.dart';

class FineTuneRatingBar extends StatelessWidget {
  final double value; 
  final ValueChanged<double> onChanged;

  const FineTuneRatingBar({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: (details) {
        final box = context.findRenderObject() as RenderBox;
        final localPos = box.globalToLocal(details.globalPosition);
        final starWidth = box.size.width / 5;
        double rawRating = (localPos.dx / starWidth); 
        rawRating = rawRating.clamp(0.0, 5.0);

        double rating = (rawRating * 2);
        rating = (rating * 10).round() / 10.0;

        onChanged(rating);
      },
      onTapDown: (details) {
        final box = context.findRenderObject() as RenderBox;
        final localPos = box.globalToLocal(details.globalPosition);
        final starWidth = box.size.width / 5;
        double rawRating = (localPos.dx / starWidth);
        rawRating = rawRating.clamp(0.0, 5.0);
        double rating = (rawRating * 2);
        rating = (rating * 10).round() / 10.0;
        onChanged(rating);
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(5, (index) {
          final starIndex = index + 1;
          final filledStars = value / 2.0;
          IconData icon;
          if (filledStars >= starIndex) {
            icon = Icons.star_rounded;
          } else if (filledStars >= starIndex - 0.5) {
            icon = Icons.star_half_rounded;
          } else {
            icon = Icons.star_border_rounded;
          }
          return Icon(icon, color: Colors.amber, size: 45);
        }),
      ),
    );
  }
}
