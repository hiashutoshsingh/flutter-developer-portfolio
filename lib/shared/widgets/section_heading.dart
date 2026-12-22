import 'package:material_ui/material_ui.dart';

import '../../core/layout/responsive.dart';
import '../../core/theme/app_colors.dart';

/// "01. About Me ————"
class SectionHeading extends StatelessWidget {
  const SectionHeading({super.key, required this.number, required this.title});

  final String number;
  final String title;

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    return Padding(
      padding: const EdgeInsets.only(bottom: 40),
      child: Row(
        children: [
          Text(
            '$number ',
            style: TextStyle(
              color: AppColors.green,
              fontSize: mobile ? 18 : 22,
            ),
          ),
          Flexible(
            child: Text(
              title,
              style: TextStyle(
                color: AppColors.lightestSlate,
                fontSize: mobile ? 26 : 32,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 20),
          if (!mobile)
            Expanded(
              child: Container(
                height: 1,
                constraints: const BoxConstraints(maxWidth: 300),
                color: AppColors.lightestNavy,
              ),
            ),
        ],
      ),
    );
  }
}
