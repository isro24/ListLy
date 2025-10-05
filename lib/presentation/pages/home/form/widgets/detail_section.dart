import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:listly/core/config/app_styles.dart';
import 'package:listly/core/constants/colors.dart';
import 'package:listly/presentation/pages/home/form/widgets/form_helper.dart';
import 'package:listly/presentation/providers/metadata/genre_provider.dart';
import 'package:listly/presentation/providers/items/item_form_provider.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';
import 'package:provider/provider.dart';
import 'package:listly/gen_l10n/app_localizations.dart';

class DetailsSection extends StatefulWidget {
  const DetailsSection({super.key});

  @override
  State<DetailsSection> createState() => _DetailsSectionState();
}

class _DetailsSectionState extends State<DetailsSection> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(transparentSystemUiStyle);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ItemFormProvider>();
    final genreProvider = context.watch<GenreProvider>();
    final l10n = AppLocalizations.of(context)!;

    return FormSectionContainer(
      title: l10n.formSectionDetails,
      children: [
        FormField<List<int>>(
          initialValue: provider.selectedGenres,
          key: ValueKey(provider.selectedGenres.join(',')),
          validator: (values) =>
              values == null || values.isEmpty ? l10n.formValidatorMinOneGenre : null,
          builder: (state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MultiSelectDialogField<int>(
                  items: genreProvider.genres
                      .map((g) => MultiSelectItem<int>(g.id!, g.name))
                      .toList(),
                  initialValue: provider.selectedGenres,
                  title: Text(l10n.formFieldSelectGenreTitle),
                  selectedColor: AppColors.blue,
                  searchable: true,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  buttonIcon: const Icon(Icons.palette, color: AppColors.blue),
                  buttonText: Text(
                    l10n.formFieldSelectGenreTitle,
                    style: TextStyle(
                      color: state.hasError ? Colors.red : Colors.black87,
                      fontSize: 16,
                      height: 2.5,
                    ),
                  ),
                  onConfirm: (values) {
                    context.read<ItemFormProvider>().onGenresConfirm(values);
                    state.didChange(values);
                    state.validate();
                  },
                  chipDisplay: MultiSelectChipDisplay(
                    chipColor: AppColors.blue.withAlpha(26),
                    textStyle: const TextStyle(color: AppColors.blue),
                  ),
                ),
                if (state.hasError)
                  Padding(
                    padding: const EdgeInsets.only(top: 4, left: 12),
                    child: Text(
                      state.errorText!,
                      style: const TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 16),
        ModernFormField(
          controller: provider.descriptionController,
          label: l10n.globalDescription,
          icon: Icons.description,
          maxLines: 3,
          isRequired: false,
        ),
      ],
    );
  }
}