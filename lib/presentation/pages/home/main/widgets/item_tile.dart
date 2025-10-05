import 'dart:io';
import 'package:flutter/material.dart';
import 'package:listly/core/constants/colors.dart';
import 'package:listly/data/models/item_model.dart';
import 'package:listly/data/models/type_model.dart';
import 'package:listly/data/models/genre_model.dart';
import 'package:listly/presentation/providers/metadata/type_provider.dart';
import 'package:listly/presentation/providers/metadata/genre_provider.dart';
import 'package:listly/presentation/providers/metadata/item_genre_provider.dart';
import 'package:provider/provider.dart';
import 'package:listly/gen_l10n/app_localizations.dart';
import 'dart:math' as math;


class ItemTile extends StatefulWidget {
  final ItemModel item;
  final int index;
  final bool selected;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final VoidCallback? onEditProgress;

  const ItemTile({super.key, required this.item, required this.index, this.selected = false, this.onTap, this.onLongPress, this.onEditProgress});

  @override
  State<ItemTile> createState() => _ItemTileState();
}

class _ItemTileState extends State<ItemTile> with SingleTickerProviderStateMixin {
  
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

Color _getUserStatusColor(String statusUser) {
  switch (statusUser) {
    case "Plan to Watch":
    case "Plan to Read":
      return Colors.lightBlueAccent;
    case "Watching":
    case "Reading":
      return Colors.orange;
    case "Completed":
      return Colors.green;
    case "Dropped":
      return Colors.red;
    case "On Hold":
      return Colors.grey;
    default:
      return Colors.grey;
  }
}

  IconData _getUserStatusIcon(String statusUser) {
  switch (statusUser) {
    case "Plan to Watch":
    case "Plan to Read":
      return Icons.schedule;
    case "Watching":
    case "Reading":
      return Icons.play_arrow;
    case "Completed":
      return Icons.check_circle;
    case "Dropped":
      return Icons.cancel;
    case "On Hold":
      return Icons.pause_circle;
    default:
      return Icons.help_outline;
  }
}

  String _getTranslatedUserStatus(String statusUser, AppLocalizations l10n) {
    switch (statusUser) {
      case "Plan to Watch":
        return l10n.statusUserPlanToWatch;
      case "Plan to Read":
        return l10n.statusUserPlanToRead;
      case "Watching":
        return l10n.statusUserWatching;
      case "Reading":
        return l10n.statusUserReading;
      case "Completed":
        return l10n.statusUserCompleted;
      case "Dropped":
        return l10n.statusUserDropped;
      case "On Hold":
        return l10n.statusUserOnHold;
      default:
        return statusUser;
    }
  }

@override
Widget build(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  final types = context.watch<TypeProvider>().types;
  final typeName = types.firstWhere(
    (t) => t.id == widget.item.typeId,
    orElse: () => TypeModel(name: "Unknown"),
  ).name;

  final itemGenreProvider = context.watch<ItemGenreProvider>();
  final allGenres = context.watch<GenreProvider>().genres;

  final genreIds = itemGenreProvider.itemGenres[widget.item.id] ?? [];

  final genreNames = genreIds.map((gId) {
    final genre = allGenres.firstWhere(
      (gen) => gen.id == gId,
      orElse: () => GenreModel(id: gId, name: "Unknown"),
    );
    return genre.name;
  }).toList();

  return AnimatedScale(
      duration: const Duration(milliseconds: 150),
      scale: _isPressed ? 0.97 : 1.0,
      child: Card(
        elevation: 0,
        color: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: widget.selected
              ? const BorderSide(color: AppColors.blue, width: 2.5)
              : BorderSide.none,
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            setState(() => _isPressed = true);
            widget.onTap?.call();
            Future.delayed(const Duration(milliseconds: 200), () {
              if (mounted) setState(() => _isPressed = false);
            });
          },
          onLongPress: widget.onLongPress,
          onHighlightChanged: (isPressed) {
            if (mounted) setState(() => _isPressed = isPressed);
          },
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(20), 
                  boxShadow: [
                    BoxShadow(
                      color: _isPressed
                          ? const Color.fromARGB(66, 0, 0, 0) 
                          : const Color.fromARGB(30, 0, 0, 0), 
                      blurRadius: 20,
                      offset: _isPressed ? const Offset(0, 8) : const Offset(0, 5),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Row(
                    children: [
                      _buildImage(widget.item),
                      const SizedBox(width: 16),
                      Expanded(child: _buildInfo(widget.item, typeName, genreNames, l10n)),
                    ],
                  ),
                ),
              ),

              if (widget.item.isPinned)
                Positioned(
                  top: 10,
                  right: 10,
                  child: Transform.rotate(
                    angle: 45 * math.pi / 180,
                    child: Icon(
                      Icons.push_pin,
                      size: 22,
                      color: AppColors.blue,
                    ),
                  ),
                ),

              if (widget.selected)
                Positioned(
                  bottom: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppColors.blue,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check,
                      color: AppColors.white,
                      size: 18,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage(ItemModel item) {
  return Container(
    width: 80,
    height: 120,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      color: AppColors.grey100,
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        children: [
          Positioned.fill(
            child: item.image != null
                ? Image.file(
                    File(item.image!),
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _buildPlaceholder(),
                  )
                : _buildPlaceholder(),
          ),

          if (item.releasedDay != null && item.releasedDay!.isNotEmpty)
            Positioned(
              bottom: 0,
              left: 6,
              right: 6,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.black.withAlpha(150),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  item.releasedDay!,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
        ],
      ),
    ),
  );
}


  Widget _buildPlaceholder() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.blue.withAlpha(20),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(Icons.image_outlined,
          color: AppColors.blue.withAlpha(100), size: 32),
    );
  }

  Widget _buildInfo(ItemModel item, String typeName, List<String> genreNames, AppLocalizations l10n) {
    final translatedStatus = _getTranslatedUserStatus(item.statusUser, l10n);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(item.title,
            style: const TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.black),
            maxLines: 2,
            overflow: TextOverflow.ellipsis),
        const SizedBox(height: 5),
        Row(
          children: [
            _buildBadge(Icons.category_outlined, typeName, AppColors.blue),
            const SizedBox(width: 8),
            _buildBadge(_getUserStatusIcon(item.statusUser), translatedStatus, _getUserStatusColor(item.statusUser)),
          ],
        ),
        if (item.lastProgress > 0 || item.rating != null) ...[
          const SizedBox(height: 2),
          _buildProgressRating(item),
        ],
        if (genreNames.isNotEmpty) ...[
          const SizedBox(height: 2),
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: genreNames
                .take(3)
                .map((name) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.grey100,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.grey200),
                      ),
                      child: Text(name,
                          style: TextStyle(
                              fontSize: 10,
                              color: AppColors.grey700,
                              fontWeight: FontWeight.w500)),
                    ))
                .toList(),
          ),
        
      ],  
      ],
    );
  }

  Widget _buildBadge(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withAlpha(26),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildProgressRating(ItemModel item) {
    final l10n = AppLocalizations.of(context)!;
    List<Widget> children = [];
    final progressType = item.progressType;
    final lastProgress = item.lastProgress;

    if (item.lastProgress > 0) {
      children.addAll([
        Icon(Icons.trending_up_rounded, size: 14, color:  AppColors.grey500),
        const SizedBox(width: 4),
      Text(l10n.homeItemCardLastProgress(progressType, lastProgress),
            style: TextStyle(color: AppColors.grey500, fontSize: 12)),
      ]);
    }

    if (item.lastProgress > 0 && item.rating != null) {
      children.addAll([
        const SizedBox(width: 5),
        Container(width: 1, height: 12, color:  AppColors.grey200),
        const SizedBox(width: 5),
      ]);
    }

    if (item.rating != null) {
      children.addAll([
        Icon(Icons.star_rounded, size: 14, color: AppColors.amber),
        const SizedBox(width: 4),
        Text("${item.rating!.toStringAsFixed(1)}${l10n.homeItemCardRatingSuffix}", style: TextStyle(color: AppColors.grey500, fontSize: 12)),
      ]);
    }

    children.add(const Spacer()); 
    children.add(
      IconButton(
        icon: const Icon(Icons.edit_note_rounded),
        iconSize: 22,
        color: AppColors.grey400,
        visualDensity: VisualDensity.compact,
        padding: EdgeInsets.zero,
        onPressed: widget.onEditProgress, 
      ),
    );

    return Row(children: children);
  }
}
