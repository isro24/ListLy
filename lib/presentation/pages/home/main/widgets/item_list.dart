import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:listly/core/constants/colors.dart';
import 'package:listly/presentation/pages/home/main/widgets/item_tile.dart';
import 'package:listly/data/models/item_model.dart';
import 'package:listly/gen_l10n/app_localizations.dart';

class ItemList extends StatelessWidget {
  final List<ItemModel> items;
  final ScrollController? scrollController;
  final Set<int> selectedIds;
  final void Function(ItemModel) onTap;
  final void Function(ItemModel) onLongPress;
  final void Function(ItemModel) onEditProgress;

  const ItemList({
    super.key,
    required this.items,
    this.scrollController,
    required this.selectedIds,
    required this.onTap,
    required this.onLongPress,
    required this.onEditProgress,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Stack(
      children: [
        AnimationLimiter(
          child: ListView.separated(
            controller: scrollController,
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 8), 
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 2),
            itemBuilder: (context, index) {
              final item = items[index];
              return AnimationConfiguration.staggeredList(
                position: index,
                duration: const Duration(milliseconds: 375),
                child: SlideAnimation(
                  verticalOffset: 50.0,
                  child: FadeInAnimation(
                    child: ItemTile( 
                      key: ValueKey(item.id),
                      item: item,
                      index: index,
                      selected: selectedIds.contains(item.id),
                      onTap: () => onTap(item),
                      onLongPress: () => onLongPress(item),
                      onEditProgress: () => onEditProgress(item),
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        if (items.isEmpty)
        _EmptyStateWithAnimation( 
          title: l10n.homeEmptyListTitle,
          subtitle: l10n.homeEmptyListSubtitle,
        ),
      ],
    );
  }
}


class _EmptyStateWithAnimation extends StatefulWidget {
  final String title;
  final String subtitle;

  const _EmptyStateWithAnimation({
    required this.title,
    required this.subtitle,
  });

  @override
  State<_EmptyStateWithAnimation> createState() => _EmptyStateWithAnimationState();
}

class _EmptyStateWithAnimationState extends State<_EmptyStateWithAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
    
    _scaleAnimation = Tween<double>(begin: 0.9, end: 1.1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ScaleTransition(
              scale: _scaleAnimation,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.grey100.withAlpha(17),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.inbox_rounded,
                  size: 56,
                  color: AppColors.blue,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.grey700,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                widget.subtitle,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.grey500,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}