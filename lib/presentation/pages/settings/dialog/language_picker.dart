import 'package:flutter/material.dart';
import 'package:listly/core/utils/custome_snackbar.dart';
import 'package:listly/core/utils/modal_bottom_sheet.dart';
import 'package:listly/presentation/providers/ui/settings_provider.dart';
import 'package:listly/gen_l10n/app_localizations.dart';

void showLanguagePicker(BuildContext context, SettingsProvider provider) {
  final l10n = AppLocalizations.of(context)!;

  final languages = [
  {'name': 'Bahasa Indonesia', 'flag': '🇮🇩', 'code': 'id'},
  {'name': 'English', 'flag': '🇺🇸', 'code': 'en'},
];

final options = languages
    .map(
      (lang) => ModalBottomSheetOption<String>(
        title: lang['name']!,
        subtitle: lang['flag'], 
        value: lang['code']!,
      ),
    )
    .toList();

showCustomModalBottomSheet<String>(
  context: context,
  title: l10n.settingsSelectLanguage,
  options: options,
).then((selectedCode) {
  if (selectedCode == null) return;
  provider.setLocale(selectedCode);

  final message = selectedCode == 'id'
      ? 'Bahasa diubah ke Indonesia'
      : 'Language changed to English';

  showAppSnackBar(
    context: context,
    message: message,
    type: SnackBarType.success,
  );
});

}
