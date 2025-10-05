import 'package:flutter/material.dart';
import 'package:listly/core/components/custom_dropdown.dart';
import 'package:listly/core/constants/colors.dart';
import 'package:listly/core/utils/app_translator.dart';
import 'package:listly/presentation/pages/home/form/widgets/fine_tune_bar.dart';
import 'package:listly/presentation/pages/home/form/widgets/form_helper.dart';
import 'package:listly/presentation/providers/items/item_form_provider.dart';
import 'package:provider/provider.dart';
import 'package:listly/gen_l10n/app_localizations.dart';

class ProgressRatingSection extends StatelessWidget {
  const ProgressRatingSection({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ItemFormProvider>();
    final l10n = AppLocalizations.of(context)!;

    return FormSectionContainer(
      title: l10n.formSectionProgressRating,
      children: [
        CustomDropdown<String>(
           key: ValueKey('status_user_${provider.selectedType}'),
          label: l10n.statusUser,
          value: provider.statusUserOptions.contains(provider.selectedUserStatus)
              ? provider.selectedUserStatus
              : null,
          items: provider.statusUserOptions
          .map((s) => DropdownMenuItem<String>(
              value: s, child: Text(AppTranslator.translate(context, s))))
          .toList(),
          onChanged: (val) =>
              context.read<ItemFormProvider>().onStatusUserChanged(val),
          variant: CustomDropdownVariant.form,
          icon: Icons.sync_alt,
        ),
        const SizedBox(height: 16),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: CustomDropdown<String>(
                key: ValueKey(provider.progressType), 
                label: l10n.formFieldProgress,
                value: provider.progressType,
                items: provider.progressTypeOptions
                    .map((e) => DropdownMenuItem<String>(
                        value: e, child: Text(AppTranslator.translate(context, e))))
                    .toList(),
                onChanged: (val) =>
                    context.read<ItemFormProvider>().onProgressTypeChanged(val),
                variant: CustomDropdownVariant.form,
                icon: Icons.percent,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ModernFormField(
                controller: provider.progressNumberController,
                label: l10n.formFieldCount,
                icon: Icons.numbers,
                keyboardType: TextInputType.number,
                isRequired: false,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.globalRating,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            FineTuneRatingBar(
              value: provider.selectedRating ?? 0.0,
              onChanged: (rating) =>
                  context.read<ItemFormProvider>().onRatingUpdate(rating),
            ),
            if (provider.selectedRating != null) ...[
              const SizedBox(height: 8),
              Center(
                  child: Text(
                      "${(provider.selectedRating!).toStringAsFixed(1)}${l10n.formRatingSuffix}",
                      style: const TextStyle(
                          color: AppColors.blue, fontWeight: FontWeight.bold))),
            ],
          ],
        ),
      ],
    );
  }
}
