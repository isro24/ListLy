import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:listly/core/config/app_styles.dart';
import 'package:listly/core/utils/util.dart';
import 'package:listly/data/models/item_model.dart';
import 'package:listly/presentation/layout/second_app_bar.dart';
import 'package:listly/presentation/pages/home/form/widgets/additional_info_section.dart';
import 'package:listly/presentation/pages/home/form/widgets/basic_info_section.dart';
import 'package:listly/presentation/pages/home/form/widgets/detail_section.dart';
import 'package:listly/presentation/pages/home/form/widgets/image_section.dart';
import 'package:listly/presentation/pages/home/form/widgets/progress_rating_section.dart';
import 'package:listly/presentation/providers/items/item_form_provider.dart';
import 'package:listly/presentation/providers/metadata/genre_provider.dart';
import 'package:listly/presentation/providers/metadata/item_genre_provider.dart';
import 'package:listly/presentation/providers/items/item_provider.dart';
import 'package:listly/presentation/providers/ui/settings_provider.dart';
import 'package:listly/presentation/providers/metadata/type_provider.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:listly/gen_l10n/app_localizations.dart';

class ItemFormPage extends StatelessWidget {
  final ItemModel? item;
  const ItemFormPage({super.key, this.item});

  bool get isEditMode => item != null;

  @override
  Widget build(BuildContext context) {

  WidgetsBinding.instance.addPostFrameCallback((_) {
      SystemChrome.setSystemUIOverlayStyle(defaultSystemUiStyle);
  });

    return ChangeNotifierProvider(
      create: (ctx) => ItemFormProvider(
        initialItem: item, 
        itemProvider: ctx.read<ItemProvider>(),
        genreProvider: ctx.read<GenreProvider>(), 
        itemGenreProvider: ctx.read<ItemGenreProvider>(),
        settingsProvider: ctx.read<SettingsProvider>(),
        typeProvider: ctx.read<TypeProvider>(),
      ),
      child: _ItemFormView(isEditMode: isEditMode),
    );
  }
}

class _ItemFormView extends StatelessWidget {
  final bool isEditMode;
  const _ItemFormView({required this.isEditMode});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ItemFormProvider>();
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: SecondAppBar(title: isEditMode ? l10n.formUpdateItemTitle : l10n.formAddItemTitle),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: provider.formKey,
            autovalidateMode: AutovalidateMode.disabled,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const BasicInfoSection(),
                const DetailsSection(),
                const ProgressRatingSection(),
                const AdditionalInfoSection(),
                const ImageSection(),
                const SizedBox(height: 32),
                _SaveOrUpdateButton(isEditMode: isEditMode),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SaveOrUpdateButton extends StatelessWidget {
  final bool isEditMode;
  const _SaveOrUpdateButton({required this.isEditMode});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ItemFormProvider>();
    final l10n = AppLocalizations.of(context)!;

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).primaryColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        icon: provider.isSaving
            ? Container(width: 24, height: 24, padding: const EdgeInsets.all(2.0), child: const CircularProgressIndicator(color: Colors.white, strokeWidth: 3))
            : const Icon(Icons.save_rounded, color: Colors.white),
        label: Text(
          provider.isSaving ? (isEditMode ? l10n.formUpdating : l10n.formSaving) : (isEditMode ? l10n.globalEdit : l10n.globalSave),
          style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        onPressed: provider.isSaving ? null : () async {
          final router = GoRouter.of(context);
          final result = await provider.saveOrUpdateItem();

          if (!context.mounted) return;

          switch(result) {
            case SaveResult.success:
              showAppSnackBar(
                context: context,
                message: isEditMode ? l10n.formSuccessUpdate : l10n.formSuccessSave,
                type: SnackBarType.success,
                bottomOffset: isEditMode 
                      ? kBottomNavigationBarHeight + MediaQuery.of(context).padding.bottom + 8 
                      : kBottomNavigationBarHeight + MediaQuery.of(context).padding.bottom + 60,              
                      );
              if (router.canPop()) router.pop();
              break;
            case SaveResult.duplicate:
              showAppSnackBar(
                context: context,
                message: isEditMode ? l10n.duplicateItemError : l10n.duplicateItemError,
                type: SnackBarType.error,
                bottomOffset: kBottomNavigationBarHeight + MediaQuery.of(context).padding.bottom + 8
              );
              break;
            case SaveResult.error:
              showAppSnackBar(
                context: context,
                message: isEditMode ? l10n.formErrorUpdate : l10n.formErrorSave,
                type: SnackBarType.error,
                bottomOffset: kBottomNavigationBarHeight + MediaQuery.of(context).padding.bottom + 8
              );
              break;
          }
        }
      ),
    );
  }
}