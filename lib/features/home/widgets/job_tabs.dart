import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/hoverable.dart';

/// Vertical company list with a sliding highlight (desktop / tablet).
class VerticalJobTabs extends StatelessWidget {
  const VerticalJobTabs({
    super.key,
    required this.labels,
    required this.selected,
    required this.onSelect,
  });

  static const tabHeight = 44.0;
  static const width = 220.0;

  final List<String> labels;
  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: Container(width: 2, color: AppColors.lightestNavy),
          ),
          AnimatedPositioned(
            duration: Motion.medium,
            curve: Motion.curve,
            left: 0,
            top: selected * tabHeight,
            child: Container(
              width: 2,
              height: tabHeight,
              color: AppColors.green,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < labels.length; i++)
                _JobTab(
                  label: labels[i],
                  selected: i == selected,
                  height: tabHeight,
                  onTap: () => onSelect(i),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Horizontally scrolling company list (phones).
class HorizontalJobTabs extends StatelessWidget {
  const HorizontalJobTabs({
    super.key,
    required this.labels,
    required this.selected,
    required this.onSelect,
  });

  final List<String> labels;
  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: labels.length,
        itemBuilder: (context, i) => _JobTab(
          label: labels[i],
          selected: i == selected,
          underline: true,
          onTap: () => onSelect(i),
        ),
      ),
    );
  }
}

class _JobTab extends StatelessWidget {
  const _JobTab({
    required this.label,
    required this.selected,
    required this.onTap,
    this.height,
    this.underline = false,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final double? height;

  /// Horizontal tabs mark the selection with a bottom border.
  final bool underline;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: Hoverable(
        onTap: onTap,
        builder: (context, hovered) {
          final active = selected || hovered;
          return AnimatedContainer(
            duration: Motion.fast,
            height: height,
            alignment: underline ? Alignment.center : Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: active ? AppColors.lightNavy : Colors.transparent,
              border: underline
                  ? Border(
                      bottom: BorderSide(
                        color: selected
                            ? AppColors.green
                            : AppColors.lightestNavy,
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
                color: active ? AppColors.green : AppColors.slate,
              ),
            ),
          );
        },
      ),
    );
  }
}
