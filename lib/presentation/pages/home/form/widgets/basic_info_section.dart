import 'package:flutter/material.dart';
import 'package:listly/core/components/custom_dropdown.dart';
import 'package:listly/core/utils/app_translator.dart';
import 'package:listly/core/utils/custome_snackbar.dart';
import 'package:listly/presentation/pages/home/form/widgets/form_helper.dart';
import 'package:listly/presentation/providers/items/item_form_provider.dart';
import 'package:provider/provider.dart';
import 'package:listly/gen_l10n/app_localizations.dart';

class BasicInfoSection extends StatelessWidget {
  const BasicInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ItemFormProvider>();
    final l10n = AppLocalizations.of(context)!;

    return FormSectionContainer(
      title: l10n.formSectionBasic,
      children: [
        ModernFormField(
          controller: provider.titleController,
          label: l10n.globalTitle,
          icon: Icons.title,
          textCapitalization: TextCapitalization.words,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          
          suffixIcon: Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.search),
                onPressed: provider.isFetchingAniList
                    ? null 
                    : () async {
                        FocusScope.of(context).unfocus();

                        final isFound = await context
                            .read<ItemFormProvider>()
                            .fetchFromApi();

                        if (context.mounted && !isFound) {
                          showAppSnackBar(
                            context: context,
                            message: l10n.formAnilistNotFound,
                            type: SnackBarType.info,
                            bottomOffset: kBottomNavigationBarHeight +
                                MediaQuery.of(context).padding.bottom +
                                8,
                          );
                        }
                      },
              ),
              if (provider.isFetchingAniList)
                SizedBox(
                  width: 26, 
                  height: 26,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.0, 
                  ),
                ),
            ],
          ),
          
          onChanged: (val) {
            final selection = provider.titleController.selection;
            provider.titleController.text = val;
            provider.titleController.selection = selection;
          },
        ),
        const SizedBox(height: 16),
        CustomDropdown<int>(
          label: l10n.globalType,
          value: provider.selectedType,
          items: provider
              .getTypesForDropdown()
              .map((type) => DropdownMenuItem<int>(
                    value: type.id,
                    child: Text(type.name),
                  ))
              .toList(),
          onChanged: (val) =>
              context.read<ItemFormProvider>().onTypeChanged(val),
          variant: CustomDropdownVariant.form,
          icon: Icons.category_outlined,
          validator: (val) {
            if (val == null) {
              return l10n.formFieldSelectType;
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        CustomDropdown<String>(
          key: ValueKey(
              provider.selectedOriginalStatus ?? 'status_original_null'),
          label: l10n.statusOriginal,
          value: provider.selectedOriginalStatus,
          items: provider.statusOriginalOptions
              .map((s) => DropdownMenuItem<String>(
                  value: s, child: Text(AppTranslator.translate(context, s))))
              .toList(),
          onChanged: (val) =>
              context.read<ItemFormProvider>().onStatusOriginalChanged(val),
          variant: CustomDropdownVariant.form,
          icon: Icons.source,
        ),
      ],
    );
  }
}