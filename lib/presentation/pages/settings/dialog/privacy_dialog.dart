import 'package:flutter/material.dart';
import 'package:listly/core/utils/custome_snackbar.dart';
import 'package:listly/core/utils/show_dialog_with_transparent_navbar.dart';
import 'package:listly/gen_l10n/app_localizations.dart';
import 'package:listly/presentation/providers/ui/settings_provider.dart';

Future<void> handlePrivacy(BuildContext context, SettingsProvider provider) async {
  final l10n = AppLocalizations.of(context)!;

  if (provider.pin == null) {
    final created = await showDialogWithTransparentNavBar<bool>(
      context: context,
      builder: (_) => _PinSetupDialog(provider: provider, l10n: l10n),
    );
    if (created != true) return;

    if (!context.mounted) return;
  }

  final pinResult = await showDialogWithTransparentNavBar<bool>(
    context: context,
    builder: (_) => _PinVerifyDialog(provider: provider, l10n: l10n),
  );

  if (!context.mounted) return;

  if (pinResult == true) {
    await showDialogWithTransparentNavBar(
      context: context,
      builder: (_) => _PrivacySwitchDialog(provider: provider, l10n: l10n),
    );
  }
}

class _PinSetupDialog extends StatefulWidget {
  final SettingsProvider provider;
  final AppLocalizations l10n;
  const _PinSetupDialog({required this.provider, required this.l10n});

  @override
  State<_PinSetupDialog> createState() => _PinSetupDialogState();
}

class _PinSetupDialogState extends State<_PinSetupDialog> {
  final pinController = TextEditingController();
  final confirmController = TextEditingController();

  @override
  void dispose() {
    pinController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Column(
        children: [
          Icon(Icons.lock_outline_rounded, size: 40, color: Colors.blue.shade600),
          const SizedBox(height: 8),
          Text(widget.l10n.pinSetupTitle,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.blue.shade700)),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildPinField(pinController, widget.l10n.globalPin),
          const SizedBox(height: 16),
          _buildPinField(confirmController, widget.l10n.pinSetupConfirmHint),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(widget.l10n.globalCancel, style: TextStyle(color: Colors.grey.shade600)),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue.shade600,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          onPressed: () {
            if (pinController.text.isNotEmpty &&
                pinController.text == confirmController.text) {
              widget.provider.setPin(pinController.text);
              Navigator.pop(context, true);
            } else {
              showAppSnackBar(
                context: context,
                message: widget.l10n.pinSetupMismatch,
                type: SnackBarType.error,
              );
            }
          },
          child: Text(widget.l10n.globalSave, style: const TextStyle(color: Colors.white)),
        ),
      ],
    );
  }

  Widget _buildPinField(TextEditingController controller, String hint) {
    return TextField(
      controller: controller,
      obscureText: true,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(Icons.lock_outline, color: Colors.blue.shade400),
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

class _PinVerifyDialog extends StatelessWidget {
  final SettingsProvider provider;
  final AppLocalizations l10n;

  const _PinVerifyDialog({required this.provider, required this.l10n});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Column(
        children: [
          Icon(Icons.lock_open_rounded, size: 40, color: Colors.blue.shade600),
          const SizedBox(height: 8),
          Text(l10n.pinInputTitle,
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue.shade700)),
        ],
      ),
      content: TextField(
        controller: controller,
        obscureText: true,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          hintText: l10n.globalPin,
          prefixIcon: Icon(Icons.lock_outline, color: Colors.blue.shade400),
          filled: true,
          fillColor: Colors.grey.shade50,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(l10n.globalCancel, style: TextStyle(color: Colors.grey.shade600)),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue.shade600,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          onPressed: () {
            if (controller.text == provider.pin) {
              Navigator.pop(context, true);
            } else {
              showAppSnackBar(
                context: context,
                message: l10n.pinInputWrong,
                type: SnackBarType.error,
                bottomOffset: kBottomNavigationBarHeight +
                    MediaQuery.of(context).padding.bottom +
                    8,
              );
            }
          },
          child: Text(l10n.pinInputConfirm, style: const TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}

class _PrivacySwitchDialog extends StatelessWidget {
  final SettingsProvider provider;
  final AppLocalizations l10n;

  const _PrivacySwitchDialog({required this.provider, required this.l10n});

  @override
  Widget build(BuildContext context) {
    bool showAdult = provider.hideAdultContent ?? false;
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(l10n.privacyAdultContentTitle,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue.shade700)),
      content: StatefulBuilder(
        builder: (context, setStateDialog) => SwitchListTile(
          title: Text(l10n.privacyAdultContentSwitch,
              style: const TextStyle(fontWeight: FontWeight.w500)),
          subtitle: Text(l10n.privacyAdultContentSubtitle, style: const TextStyle(fontSize: 13)),
          value: showAdult,
          onChanged: (val) {
            setStateDialog(() => showAdult = val);
            provider.setHideAdultContent(val);
          },
          activeColor: Colors.orange,
          contentPadding: EdgeInsets.zero,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.globalClose, style: TextStyle(color: Colors.blue.shade600)),
        ),
      ],
    );
  }
}
