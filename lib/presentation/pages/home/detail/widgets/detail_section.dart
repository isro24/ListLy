import 'package:flutter/material.dart';
import 'package:listly/core/utils/app_translator.dart';
import 'package:listly/data/models/item_model.dart';
import 'package:listly/presentation/pages/home/detail/widgets/genre_chip.dart';
import 'package:listly/presentation/providers/items/detail_provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:listly/gen_l10n/app_localizations.dart';

import '../utils/detail_helper.dart';
import 'detail_section_card.dart';
import 'info_card.dart';
import 'metadata_row.dart';

class DetailHeaderTitle extends StatelessWidget {
  final ItemModel item;
  final AppLocalizations l10n;
  final DetailProvider provider;

  const DetailHeaderTitle({
    super.key,
    required this.item,
    required this.l10n,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    final genreNames = provider.genreNames;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: SelectableText(
                item.title,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.open_in_new),
              iconSize: 22,
              color: Colors.grey.shade700,
              tooltip: l10n.globalSearch, 
              onPressed: () {
                final int? progress = item.lastProgress;
                String query = item.title;
                if (progress != null && progress > 0 && item.progressType != null) {
                  query += " ${item.progressType} ${progress + 1}";
                }
                launchGoogleSearch(query);
              },

            ),
          ],
        ),
        if (genreNames.isNotEmpty) ...[
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: genreNames
                .map((name) => GenreChip(name: name))
                .toList(),
          ),
        ]
      ],
    );
  }
}
class MainInfoSection extends StatelessWidget {
  final DetailProvider provider;
  final AppLocalizations l10n;
  
  const MainInfoSection({super.key, required this.provider, required this.l10n});

  @override
  Widget build(BuildContext context) {
    final item = provider.item;
    final translatedOriginalStatus = AppTranslator.translate(context, item.statusOriginal ?? 'Unknown');
    final translatedUserStatus = AppTranslator.translate(context, item.statusUser);

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: InfoCard(
                icon: Icons.category_outlined,
                iconColor: const Color(0xFF3B82F6), 
                label: l10n.globalType,
                value: provider.typeName,
              ),
            ),
            if (item.rating != null) ...[
              const SizedBox(width: 12),
              Expanded(
                child: InfoCard(
                  icon: Icons.star_rounded,
                  iconColor: Colors.amber.shade700,
                  label: l10n.globalRating,
                  value: "${item.rating!.toStringAsFixed(1)} / 10",
                ),
              ),
            ]
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: InfoCard(
                icon: getOriginalStatusIcon(item.statusOriginal ?? 'Unknown'),
                iconColor: getOriginalStatusColor(item.statusOriginal ?? 'Unknown'),
                label: l10n.statusOriginal,
                value: translatedOriginalStatus,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: InfoCard(
                icon: getUserStatusIcon(item.statusUser),
                iconColor: getUserStatusColor(item.statusUser),
                label: l10n.statusUser,
                value: translatedUserStatus,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class ProgressSection extends StatelessWidget {
  final ItemModel item;
  final AppLocalizations l10n;
  const ProgressSection({super.key, required this.item, required this.l10n});

  @override
  Widget build(BuildContext context) {
    final translatedProgressType = AppTranslator.translate(context, item.progressType);
    return DetailSectionCard(
      title: l10n.formFieldProgress,
      icon: Icons.trending_up_rounded,
      child: Text.rich(
        TextSpan(
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87),
          children: [
            TextSpan(text: l10n.homeItemCardLastProgress(translatedProgressType, item.lastProgress)),
          ],
        ),
      ),
    );
  }
}

class DescriptionSection extends StatelessWidget {
  final ItemModel item;
  final AppLocalizations l10n;
  const DescriptionSection({super.key, required this.item, required this.l10n});

  @override
  Widget build(BuildContext context) {
    return DetailSectionCard(
      title: l10n.globalDescription,
      icon: Icons.description_outlined,
      child: Text(item.description!, style: const TextStyle(fontSize: 14, height: 1.5, color: Colors.black87)),
    );
  }
}

class NoteSection extends StatelessWidget {
  final ItemModel item;
  final AppLocalizations l10n;
  const NoteSection({super.key, required this.item, required this.l10n});

  @override
  Widget build(BuildContext context) {
    return DetailSectionCard(
      title: l10n.globalNotes,
      icon: Icons.note_outlined,
      child: Text(item.note!, style: const TextStyle(fontSize: 14, height: 1.5, fontStyle: FontStyle.italic, color: Colors.black87)),
    );
  }
}

class MetadataSection extends StatelessWidget {
  final ItemModel item;
  final AppLocalizations l10n;
  const MetadataSection({super.key, required this.item, required this.l10n});

  @override
  Widget build(BuildContext context) {
    final translatedDay = item.releasedDay != null && item.releasedDay!.isNotEmpty
        ? AppTranslator.translate(context, item.releasedDay!)
        : '';
    return DetailSectionCard(
      title: l10n.detailSectionInfo,
      icon: Icons.info_outline,
      child: Column(
        children: [
          if (translatedDay.isNotEmpty)
            MetadataRow(icon: Icons.calendar_today_outlined, title: l10n.formFieldReleaseDay, value: translatedDay),
          if (item.createdAt != null)
            MetadataRow(icon: Icons.add_circle_outline, title: l10n.detailCreatedOn, value: formatDateTime(item.createdAt!, l10n)),
          if (item.updatedAt != null)
            MetadataRow(icon: Icons.edit_calendar_outlined, title: l10n.detailUpdatedOn, value: formatDateTime(item.updatedAt!, l10n)),
          if (item.source != null && item.source!.isNotEmpty)
            GestureDetector(
              behavior: HitTestBehavior.opaque, 
              onTap: () {
                String? url;
                switch (item.source) {
                  case 'AniList':
                    url = 'https://anilist.co/anime/${item.sourceId}';
                    break;
                  case 'TMDB':
                    url = 'https://www.themoviedb.org/movie/${item.sourceId}';
                    break;
                }
                if (url != null) {
                  launchUrl(Uri.parse(url));
                }
              },
              child: MetadataRow(
                icon: Icons.link,
                title: l10n.detailSource,
                value: item.source!,
              ),
            )
        ],
      ),
    );
  }
}