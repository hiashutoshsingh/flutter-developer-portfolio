import 'package:material_ui/material_ui.dart';

import '../../../core/layout/responsive.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../data/content/portfolio_content.dart';
import '../../../shared/widgets/reveal.dart';
import '../../../shared/widgets/section_container.dart';
import '../../../shared/widgets/section_heading.dart';
import '../state/home_section.dart';
import '../widgets/job_details.dart';
import '../widgets/job_tabs.dart';

class ExperienceSection extends StatefulWidget {
  const ExperienceSection({super.key});

  @override
  State<ExperienceSection> createState() => _ExperienceSectionState();
}

class _ExperienceSectionState extends State<ExperienceSection> {
  static const _section = HomeSection.experience;
  static const _jobs = PortfolioContent.jobs;
  static final _labels = [for (final job in _jobs) job.company];

  int _selected = 0;

  void _select(int index) => setState(() => _selected = index);

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final details = AnimatedSwitcher(
      duration: Motion.medium,
      switchInCurve: Motion.curve,
      switchOutCurve: Curves.easeIn,
      layoutBuilder: (current, previous) => Stack(
        alignment: Alignment.topLeft,
        children: [...previous, ?current],
      ),
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween(
            begin: const Offset(0, 0.04),
            end: Offset.zero,
          ).animate(animation),
          child: child,
        ),
      ),
      child: JobDetails(key: ValueKey(_selected), job: _jobs[_selected]),
    );

    return SectionContainer(
      maxWidth: 760,
      child: Reveal(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeading(number: _section.number, title: _section.heading),
            if (mobile) ...[
              HorizontalJobTabs(
                labels: _labels,
                selected: _selected,
                onSelect: _select,
              ),
              const SizedBox(height: 28),
              details,
            ] else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  VerticalJobTabs(
                    labels: _labels,
                    selected: _selected,
                    onSelect: _select,
                  ),
                  const SizedBox(width: 32),
                  Expanded(child: details),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
