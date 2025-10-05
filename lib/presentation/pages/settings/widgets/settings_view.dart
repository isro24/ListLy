import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:listly/core/config/app_styles.dart';
import 'package:listly/core/constants/colors.dart';
import 'package:listly/core/utils/confirm_delete_dialog.dart';
import 'package:listly/core/utils/custome_snackbar.dart';
import 'package:listly/core/utils/show_dialog_with_transparent_navbar.dart';
import 'package:listly/presentation/layout/main_app_bar.dart';
import 'package:listly/presentation/pages/settings/dialog/backup_and_data_dialog.dart';
import 'package:listly/presentation/pages/settings/dialog/language_picker.dart';
import 'package:listly/presentation/pages/settings/dialog/privacy_dialog.dart';
import 'package:listly/presentation/pages/settings/widgets/divider_line.dart';
import 'package:listly/presentation/pages/settings/widgets/enhanced_list_tile.dart';
import 'package:listly/presentation/pages/settings/widgets/enhanced_switch_tile.dart';
import 'package:listly/presentation/pages/settings/widgets/group_container.dart';
import 'package:listly/presentation/pages/settings/widgets/section_title.dart';
import 'package:listly/presentation/providers/auth/auth_provider.dart';
import 'package:listly/presentation/providers/metadata/genre_provider.dart';
import 'package:listly/presentation/providers/metadata/item_genre_provider.dart';
import 'package:listly/presentation/providers/items/item_provider.dart';
import 'package:listly/presentation/providers/metadata/type_provider.dart';
import 'package:listly/presentation/providers/ui/scaffold_provider.dart';
import 'package:listly/presentation/providers/ui/settings_provider.dart';
import 'package:listly/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsView(
      settingsProvider: context.watch<SettingsProvider>(),
      itemProvider: context.read<ItemProvider>(),
      genreProvider: context.read<GenreProvider>(),
      itemGenreProvider: context.read<ItemGenreProvider>(),
      typeProvider: context.read<TypeProvider>(),
    );
  }
}

class SettingsView extends StatefulWidget {
  final SettingsProvider settingsProvider;
  final ItemProvider itemProvider;
  final GenreProvider genreProvider;
  final ItemGenreProvider itemGenreProvider;
  final TypeProvider typeProvider;

  const SettingsView({
    super.key,
    required this.settingsProvider,
    required this.itemProvider,
    required this.genreProvider,
    required this.itemGenreProvider,
    required this.typeProvider,
  });

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _updateScaffold();
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<ScaffoldProvider>().clear();
      }
    });
    super.dispose();
  }

  void _updateScaffold() {
    final l10n = AppLocalizations.of(context)!;
    context.read<ScaffoldProvider>().setScaffold(
          appBar: MainAppBar(title: l10n.settingsTitle),
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settingsProvider = widget.settingsProvider;
    final itemProvider = widget.itemProvider;
    final itemGenreProvider = widget.itemGenreProvider;
    final genreProvider = widget.genreProvider;
    final typeProvider = widget.typeProvider;

    return SafeArea(
      bottom: false,
      child: ListView(
        children: [
          const SizedBox(height: 20),
          SectionTitle(
              title: l10n.settingsSectionDisplay,
              icon: Icons.palette_outlined),
          GroupContainer(
            children: [
              Opacity(
                opacity: 0.4,
                child: EnhancedSwitchTile(
                  title: l10n.settingsDarkMode,
                  subtitle: l10n.settingsComingSoon,
                  value: settingsProvider.themeMode == ThemeMode.dark,
                  onChanged: null,
                  icon: Icons.dark_mode_outlined,
                  activeColor: Colors.deepPurple,
                ),
              ),
              const DividerLine(),
              EnhancedListTile(
                leading: Icons.language,
                title: l10n.settingsLanguage,
                subtitle: settingsProvider.currentLanguageName,
                onTap: () async {
                  await showDialogWithTransparentNavBar(
                    context: context,
                    builder: (context) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        Navigator.of(context).pop(); 
                        showLanguagePicker(context, settingsProvider); 
                      });
                      return const SizedBox.shrink(); 
                    },
                  );

                },
                showArrow: true,
              ),
            ],
          ),
          const SizedBox(height: 28),
          SectionTitle(
              title: l10n.settingsSectionData, icon: Icons.storage_outlined),
          GroupContainer(
            children: [
              EnhancedListTile(
              leading: Icons.backup_outlined,
              title: l10n.settingsBackupData, 
              subtitle: l10n.settingsBackupDataSubtitle, 
              onTap: () async {
                final bool? didConfirm = await showConfirmationDialog(
                  context: context,
                  title: l10n.settingsBackupData,
                  message: l10n.confirmBackupMessage,
                  cancelText: l10n.globalCancel,
                  confirmText: l10n.globalContinue,
                );

                if (didConfirm != true) return;
                if (!context.mounted) return;
                try {
                  SystemChrome.setSystemUIOverlayStyle(transparentSystemUiStyle);

                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) => const Center(child: CircularProgressIndicator(value:null, color: AppColors.blue,)),
                  );


                final String? path = await itemProvider.backupData();
                if (context.mounted) context.pop();
                
                if (!context.mounted) return;

                showAppSnackBar(
                  context: context,
                  message: path != null ? l10n.snackbarBackupSuccess : l10n.snackbarBackupFailed,
                  type: path != null ? SnackBarType.success : SnackBarType.error,
                );
                } finally {
                    SystemChrome.setSystemUIOverlayStyle(defaultSystemUiStyle); 
                }
              },
              iconColor: Colors.blue,
            ),
            const DividerLine(),
            EnhancedListTile(
              leading: Icons.restore_outlined,
              title: l10n.settingsRestoreData, 
              subtitle: l10n.settingsRestoreDataSubtitle, 
              onTap: () async {
                final success = await itemProvider.restoreData(context);
                if (context.mounted) {
                  if (success) {
                    await itemGenreProvider.loadAllItemGenres();
                    showAppSnackBar(
                      context: context,
                      message: l10n.snackbarRestoreSuccess,
                      type: SnackBarType.success,
                    );
                  } else {
                    showAppSnackBar(
                      context: context,
                      message: l10n.snackbarRestoreFailed,
                      type: SnackBarType.pending,
                    );
                  }
                }
              },
              iconColor: Colors.orange,
            ),
            const DividerLine(),
            EnhancedListTile(
            leading: Icons.picture_as_pdf_outlined,
            title: l10n.settingsExportData,
            subtitle: l10n.settingsExportDataSubtitle,
            iconColor: Colors.redAccent,
            onTap: () async {
              final bool? didConfirm = await showConfirmationDialog(
                context: context,
                title: l10n.settingsExportData,
                message: l10n.confirmExportMessage, 
                cancelText: l10n.globalCancel,
                confirmText: l10n.globalContinue,
              );

              if (didConfirm != true) return;
              if (!context.mounted) return;

              try{
              SystemChrome.setSystemUIOverlayStyle(transparentSystemUiStyle);
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (_) => const Center(child: CircularProgressIndicator(color: AppColors.blue)),
              );

              final success = await widget.itemProvider.exportDataPdf(
                itemGenreProvider: itemGenreProvider,
                typeProvider: typeProvider,
                genreProvider: genreProvider,
              );

              if (context.mounted) context.pop();
              if (!context.mounted) return;

              showAppSnackBar(
                context: context,
                message: success ? l10n.snackbarExportPdfSuccess : l10n.snackbarExportPdfFailed,
                type: success ? SnackBarType.success : SnackBarType.error,
              );
            } finally {
              SystemChrome.setSystemUIOverlayStyle(defaultSystemUiStyle); 
            }
            },
          ),

          const DividerLine(),
          EnhancedListTile(
            leading: Icons.delete_outline,
            title: l10n.settingsDeleteAllData,
            subtitle: l10n.settingsDeleteAllDataSubtitle,
            onTap: () async {
              final bool? confirm = await showDialogWithTransparentNavBar<bool>(
                context: context,
                builder: (_) => ConfirmDeleteDialog(
                  title: l10n.settingsDeleteAllData,
                  message: l10n.confirmDeleteMessage,
                  confirmColor: Colors.red,
                ),
              );

              if (confirm == true && context.mounted) {
                await itemProvider.deleteAllData();
                await settingsProvider.resetSettings();
                showAppSnackBar(
                  context: context,
                  message: l10n.snackbarDeleteSuccess,
                  type: SnackBarType.success,
                );
              }
            },
            iconColor: Colors.red,
            titleColor: Colors.red,
          ),

            ],
          ),
          const SizedBox(height: 28),
          SectionTitle(
              title: l10n.settingsSectionSecurity,
              icon: Icons.security_outlined),
          GroupContainer(
            children: [
              EnhancedSwitchTile(
                title: l10n.settingsAppLock,
                subtitle: l10n.settingsAppLockSubtitle,
                value: settingsProvider.appLocked,
                onChanged: (isBeingEnabled) async {
                  if (isBeingEnabled) {
                    await context.push('/setup-pin');
                  } else {
                    final bool? pinVerified = await context
                        .push<bool>('/lockscreen?isVerification=true');
                    if (pinVerified == true && context.mounted) {
                      settingsProvider.setAppLocked(false);
                       context.read<AuthProvider>().unlock();
                      showAppSnackBar(
                        context: context,
                        message: l10n.snackbarAppLockDeactivated,
                        type: SnackBarType.info,
                      );
                    }
                  }
                },
                icon: Icons.lock_outline,
                activeColor: Colors.green,
              ),
              const DividerLine(),
              EnhancedListTile(
                leading: Icons.privacy_tip_outlined,
                title: l10n.settingsPrivacy,
                subtitle: l10n.settingsPrivacySubtitle,
                onTap: () {
                    FocusScope.of(context).unfocus();
                    handlePrivacy(context, settingsProvider);
                  },
                  showArrow: true,
                iconColor: Colors.purple,
              ),
            ],
          ),
          const SizedBox(height: 28),
          SectionTitle(
              title: l10n.settingsSectionAbout, icon: Icons.info_outline),
          GroupContainer(
            children: [
              EnhancedListTile(
                leading: Icons.tag_outlined,
                title: l10n.settingsVersion,
                subtitle: "1.0.0",
                showArrow: false,
              ),
            ],
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}