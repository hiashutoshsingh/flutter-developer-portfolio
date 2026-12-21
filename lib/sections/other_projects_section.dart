import 'package:material_ui/material_ui.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../widgets/reveal.dart';

class OtherProjectsSection extends StatelessWidget {
  const OtherProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    return SectionContainer(
      verticalPadding: mobile ? 32 : 48,
      child: Column(
        children: [
          Reveal(
            child: Text(
              'Other Noteworthy Projects',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: mobile ? 24 : 30,
                fontWeight: FontWeight.w600,
                color: AppColors.lightestSlate,
              ),
            ),
          ),
          const SizedBox(height: 40),
          LayoutBuilder(
            builder: (context, c) {
              const spacing = 16.0;
              final columns = c.maxWidth > 900
                  ? 3
                  : c.maxWidth > 560
                      ? 2
                      : 1;
              final w = (c.maxWidth - spacing * (columns - 1)) / columns;
              final projects = PortfolioData.otherProjects;
              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  for (var i = 0; i < projects.length; i++)
                    SizedBox(
                      width: w,
                      child: Reveal(
                        delay: Duration(milliseconds: 80 * (i % columns)),
                        child: _ProjectCard(project: projects[i]),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project});

  final OtherProject project;

  @override
  Widget build(BuildContext context) {
    final url = project.url;
    if (url == null) {
      return Hoverable(builder: _card);
    }
    return ExternalLink(
      url: url,
      semanticLabel: '${project.title} on GitHub',
      builder: _card,
    );
  }

  Widget _card(BuildContext context, bool hovered) {
    final linked = project.url != null;
    return AnimatedContainer(
      duration: Motion.medium,
      curve: Motion.curve,
      constraints: const BoxConstraints(minHeight: 220),
      transform: Matrix4.translationValues(0, hovered ? -7 : 0, 0),
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.lightNavy,
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: const Color(0xb3020c1b),
            blurRadius: hovered ? 30 : 20,
            offset: const Offset(0, 10),
            spreadRadius: -15,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.folder_open_rounded,
                color: AppColors.green,
                size: 36,
              ),
              const Spacer(),
              if (linked)
                Icon(
                  Icons.open_in_new_rounded,
                  size: 20,
                  color: hovered ? AppColors.green : AppColors.lightSlate,
                ),
            ],
          ),
          const SizedBox(height: 28),
          AnimatedDefaultTextStyle(
            duration: Motion.fast,
            style: TextStyle(
              fontFamily: kFontFamily,
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: hovered && linked
                  ? AppColors.green
                  : AppColors.lightestSlate,
            ),
            child: Text(project.title),
          ),
          const SizedBox(height: 10),
          Text(
            project.description,
            style: const TextStyle(
              color: AppColors.lightSlate,
              fontSize: 16,
              height: 1.5,
            ),
          ),
          if (project.tech.isNotEmpty) ...[
            const SizedBox(height: 20),
            Wrap(
              spacing: 14,
              children: [
                for (final t in project.tech)
                  Text(
                    t,
                    style: const TextStyle(
                      color: AppColors.slate,
                      fontSize: 13,
                      letterSpacing: 0.5,
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
