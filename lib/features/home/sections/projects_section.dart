import 'package:material_ui/material_ui.dart';

import '../../../data/content/portfolio_content.dart';
import '../../../shared/widgets/reveal.dart';
import '../../../shared/widgets/section_container.dart';
import '../../../shared/widgets/section_heading.dart';
import '../state/home_section.dart';
import '../widgets/featured_project_tile.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  static const _section = HomeSection.work;

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Reveal(
            child: SectionHeading(
              number: _section.number,
              title: _section.heading,
            ),
          ),
          for (final project in PortfolioContent.featuredProjects)
            Reveal(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 72),
                child: FeaturedProjectTile(project: project),
              ),
            ),
        ],
      ),
    );
  }
}
