import 'package:material_ui/material_ui.dart';

import '../../../core/layout/responsive.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/content/portfolio_content.dart';
import '../../../shared/widgets/reveal.dart';
import '../../../shared/widgets/section_container.dart';
import '../widgets/project_card.dart';

class OtherProjectsSection extends StatelessWidget {
  const OtherProjectsSection({super.key});

  static const _spacing = 16.0;

  static int _columnsFor(double width) => switch (width) {
    > 900 => 3,
    > 560 => 2,
    _ => 1,
  };

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    const projects = PortfolioContent.otherProjects;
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
            builder: (context, constraints) {
              final columns = _columnsFor(constraints.maxWidth);
              final cardWidth =
                  (constraints.maxWidth - _spacing * (columns - 1)) / columns;
              return Wrap(
                spacing: _spacing,
                runSpacing: _spacing,
                children: [
                  for (var i = 0; i < projects.length; i++)
                    SizedBox(
                      width: cardWidth,
                      child: Reveal(
                        // Stagger cards within a row.
                        delay: Duration(milliseconds: 80 * (i % columns)),
                        child: ProjectCard(project: projects[i]),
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
