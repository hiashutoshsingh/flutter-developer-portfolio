import 'package:material_ui/material_ui.dart';

import '../../../core/layout/responsive.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../data/models/job.dart';
import '../../../shared/widgets/bullet.dart';
import '../../../shared/widgets/external_link.dart';

class JobDetails extends StatelessWidget {
  const JobDetails({super.key, required this.job});

  final Job job;

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final titleStyle = TextStyle(
      fontSize: mobile ? 19 : 22,
      fontWeight: FontWeight.w600,
      color: AppColors.lightestSlate,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(job.title, style: titleStyle),
            ExternalLink(
              uri: Uri.parse(job.url),
              builder: (context, hovered) => Text(
                ' @ ${job.company}',
                style: titleStyle.copyWith(
                  color: AppColors.green,
                  decoration: hovered ? TextDecoration.underline : null,
                  decorationColor: AppColors.green,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(job.periodLabel, style: AppTextStyles.meta),
        const SizedBox(height: 24),
        for (final point in job.points)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Bullet(text: point, fontSize: mobile ? 16 : 17),
          ),
      ],
    );
  }
}
