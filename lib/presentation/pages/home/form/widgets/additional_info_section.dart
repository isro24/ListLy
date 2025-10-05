import 'package:flutter/material.dart';
import 'package:listly/core/components/custom_dropdown.dart';
import 'package:listly/core/utils/app_translator.dart';
import 'package:listly/presentation/pages/home/form/widgets/form_helper.dart';
import 'package:listly/presentation/providers/items/item_form_provider.dart';
import 'package:provider/provider.dart';
import 'package:listly/gen_l10n/app_localizations.dart';

class AdditionalInfoSection extends StatelessWidget {
  const AdditionalInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ItemFormProvider>();
    final l10n = AppLocalizations.of(context)!;

    return FormSectionContainer(
      title: l10n.formSectionAdditional,
      children: [
        CustomDropdown<String>(
          label: l10n.formFieldReleaseDay,
          value: provider.selectedReleaseDay,
          items: provider.releaseDayOptions
              .map((day) => DropdownMenuItem<String>(
                  value: day, child: Text(AppTranslator.translate(context, day))))
              .toList(),
          onChanged: (val) => provider.onReleaseDayChanged(val),
          variant: CustomDropdownVariant.form,
          icon: Icons.calendar_today,
        ),
        const SizedBox(height: 16),
        ModernFormField(
          controller: provider.noteController,
          label: l10n.globalNotes,
          icon: Icons.note_alt_outlined,
          isRequired: false,
          maxLines: 3,
        ),
      ],
    );
  }
}
