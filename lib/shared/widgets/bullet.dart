import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';

/// Text row with the green ▹ marker.
class Bullet extends StatelessWidget {
  const Bullet({super.key, required this.text, this.fontSize = 16});

  final String text;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: fontSize * 0.3),
          child: Icon(
            Icons.play_arrow_rounded,
            size: fontSize,
            color: AppColors.green,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: AppColors.slate,
              fontSize: fontSize,
              height: 1.6,
            ),
          ),
        ),
      ],
    );
  }
}
