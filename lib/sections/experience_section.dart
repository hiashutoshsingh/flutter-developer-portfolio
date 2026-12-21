import 'package:material_ui/material_ui.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../widgets/reveal.dart';

class ExperienceSection extends StatefulWidget {
  const ExperienceSection({super.key});

  @override
  State<ExperienceSection> createState() => _ExperienceSectionState();
}

class _ExperienceSectionState extends State<ExperienceSection> {
  static const _tabHeight = 44.0;
  static const _tabWidth = 220.0;
  int _selected = 0;

  void _select(int i) => setState(() => _selected = i);

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final jobs = PortfolioData.jobs;

    final details = AnimatedSwitcher(
      duration: Motion.medium,
      switchInCurve: Motion.curve,
      switchOutCurve: Curves.easeIn,
      layoutBuilder: (current, previous) => Stack(
        alignment: Alignment.topLeft,
        children: [...previous, ?current],
      ),
      transitionBuilder: (child, anim) => FadeTransition(
        opacity: anim,
        child: SlideTransition(
          position: Tween(
            begin: const Offset(0, 0.04),
            end: Offset.zero,
          ).animate(anim),
          child: child,
        ),
      ),
      child: _JobDetails(key: ValueKey(_selected), job: jobs[_selected]),
    );

    return SectionContainer(
      maxWidth: 760,
      child: Reveal(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeading(number: '02.', title: "Where I've Worked"),
            if (mobile) ...[
              _HorizontalTabs(
                jobs: jobs,
                selected: _selected,
                onSelect: _select,
              ),
              const SizedBox(height: 28),
              details,
            ] else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: _tabWidth,
                    child: Stack(
                      children: [
                        Positioned(
                          left: 0,
                          top: 0,
                          bottom: 0,
                          child: Container(
                            width: 2,
                            color: AppColors.lightestNavy,
                          ),
                        ),
                        AnimatedPositioned(
                          duration: Motion.medium,
                          curve: Motion.curve,
                          left: 0,
                          top: _selected * _tabHeight,
                          child: Container(
                            width: 2,
                            height: _tabHeight,
                            color: AppColors.green,
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (var i = 0; i < jobs.length; i++)
                              _Tab(
                                label: jobs[i].company,
                                selected: i == _selected,
                                height: _tabHeight,
                                onTap: () => _select(i),
                              ),
                          ],
                        ),
                      ],
                    ),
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

class _Tab extends StatelessWidget {
  const _Tab({
    required this.label,
    required this.selected,
    required this.onTap,
    this.height,
    this.horizontal = false,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final double? height;
  final bool horizontal;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: Hoverable(
        onTap: onTap,
        builder: (context, hovered) => AnimatedContainer(
          duration: Motion.fast,
          height: height,
          alignment: horizontal ? Alignment.center : Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: selected || hovered
                ? AppColors.lightNavy
                : Colors.transparent,
            border: horizontal
                ? Border(
                    bottom: BorderSide(
                      color:
                          selected ? AppColors.green : AppColors.lightestNavy,
                      width: 2,
                    ),
                  )
                : null,
          ),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 14,
              color: selected || hovered ? AppColors.green : AppColors.slate,
            ),
          ),
        ),
      ),
    );
  }
}

class _HorizontalTabs extends StatelessWidget {
  const _HorizontalTabs({
    required this.jobs,
    required this.selected,
    required this.onSelect,
  });

  final List<Job> jobs;
  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: jobs.length,
        itemBuilder: (context, i) => _Tab(
          label: jobs[i].company,
          selected: i == selected,
          horizontal: true,
          onTap: () => onSelect(i),
        ),
      ),
    );
  }
}

class _JobDetails extends StatelessWidget {
  const _JobDetails({super.key, required this.job});

  final Job job;

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              job.title,
              style: TextStyle(
                fontSize: mobile ? 19 : 22,
                fontWeight: FontWeight.w600,
                color: AppColors.lightestSlate,
              ),
            ),
            ExternalLink(
              url: job.url,
              builder: (context, hovered) => Text(
                ' @ ${job.company}',
                style: TextStyle(
                  fontSize: mobile ? 19 : 22,
                  fontWeight: FontWeight.w600,
                  color: AppColors.green,
                  decoration: hovered
                      ? TextDecoration.underline
                      : TextDecoration.none,
                  decorationColor: AppColors.green,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          [
            '${job.start} — ${job.end}',
            ?job.location,
          ].join('  ·  '),
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.lightSlate,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 24),
        for (final p in job.points)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Bullet(text: p, fontSize: mobile ? 16 : 17),
          ),
      ],
    );
  }
}
