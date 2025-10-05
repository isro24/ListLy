import 'package:flutter/material.dart';
import 'package:listly/gen_l10n/app_localizations.dart';
import 'package:listly/presentation/providers/items/item_provider.dart';

class RestoreStrategyDialog extends StatelessWidget {
  const RestoreStrategyDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      title: Column(
        children: [
          Icon(Icons.settings_backup_restore_rounded,
              size: 40, color: theme.colorScheme.primary),
          const SizedBox(height: 8),
          Text(
            l10n.restoreDialogTitle,
            style: theme.textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildOption(
            context,
            icon: Icons.delete_forever_rounded,
            iconColor: Colors.red,
            title: l10n.restoreOptionWipeTitle,
            subtitle: l10n.restoreOptionWipeSubtitle,
            value: RestoreStrategy.wipeAndReplace,
          ),
          const Divider(height: 8),
          _buildOption(
            context,
            icon: Icons.merge_type_rounded,
            iconColor: Colors.orange,
            title: l10n.restoreOptionMergeOverwriteTitle,
            subtitle: l10n.restoreOptionMergeOverwriteSubtitle,
            value: RestoreStrategy.mergeOverwrite,
          ),
          const Divider(height: 8),
          _buildOption(
            context,
            icon: Icons.add_circle_outline_rounded,
            iconColor: Colors.green,
            title: l10n.restoreOptionMergeSkipTitle,
            subtitle: l10n.restoreOptionMergeSkipSubtitle,
            value: RestoreStrategy.mergeSkip,
          ),
        ],
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          style: TextButton.styleFrom(
            foregroundColor: theme.colorScheme.primary,
          ),
          child: Text(
            l10n.globalCancel,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  Widget _buildOption(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required RestoreStrategy value,
  }) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: () => Navigator.of(context).pop(value),
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: iconColor, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: theme.textTheme.bodyLarge
                          ?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
