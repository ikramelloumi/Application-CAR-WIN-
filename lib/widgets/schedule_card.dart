import 'package:flutter/material.dart';
import '../utils/constants.dart';

/// Case d'horaire avec gestes : appui simple, double appui, appui long.
class ScheduleCard extends StatelessWidget {
  final String time;
  final bool isPast;
  final bool isNext;
  final VoidCallback onTap;
  final VoidCallback onDoubleTap;
  final VoidCallback onLongPress;

  const ScheduleCard({
    super.key,
    required this.time,
    required this.isPast,
    required this.isNext,
    required this.onTap,
    required this.onDoubleTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final Color bg = isNext
        ? AppColors.accent
        : (isPast ? Colors.grey.shade300 : Colors.white);
    final Color fg = isNext
        ? Colors.white
        : (isPast ? Colors.grey.shade600 : AppColors.primary);

    return GestureDetector(
      onTap: onTap,
      onDoubleTap: onDoubleTap,
      onLongPress: onLongPress,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          time,
          style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: fg,
              decoration: isPast ? TextDecoration.lineThrough : null),
        ),
      ),
    );
  }
}
