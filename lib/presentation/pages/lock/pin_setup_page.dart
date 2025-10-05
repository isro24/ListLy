import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:listly/core/utils/custome_snackbar.dart';
import 'package:listly/gen_l10n/app_localizations.dart';
import 'package:listly/presentation/pages/lock/widgets/pin_dot.dart';
import 'package:listly/presentation/pages/lock/widgets/pin_keypad.dart';
import 'package:listly/presentation/providers/ui/settings_provider.dart';
import 'package:provider/provider.dart';

enum PinSetupStage { create, confirm }

class PinSetupPage extends StatefulWidget {
  const PinSetupPage({super.key});

  @override
  State<PinSetupPage> createState() => _PinSetupPageState();
}

class _PinSetupPageState extends State<PinSetupPage> {
  PinSetupStage _stage = PinSetupStage.create;
  String _enteredPin = '';
  String _firstPin = '';
  final int _pinLength = 4;
  bool _isWrongPin = false;

  void _onNumberPressed(String number) {
    if (_enteredPin.length < _pinLength) {
      setState(() => _enteredPin += number);
      if (_enteredPin.length == _pinLength) {
        Future.delayed(const Duration(milliseconds: 200), _onPinComplete);
      }
    }
  }

  void _onDeletePressed() {
    if (_enteredPin.isNotEmpty) {
      setState(() => _enteredPin = _enteredPin.substring(0, _enteredPin.length - 1));
    }
  }

  void _onPinComplete() {
    final l10n = AppLocalizations.of(context)!;
    final settings = context.read<SettingsProvider>();

    if (_stage == PinSetupStage.create) {
      setState(() {
        _firstPin = _enteredPin;
        _enteredPin = '';
        _stage = PinSetupStage.confirm;
      });
    } else {
      if (_enteredPin == _firstPin) {
        settings.setPin(_firstPin);
        settings.setAppLocked(true);

        if (mounted) {
          showAppSnackBar(
            context: context,
            message: l10n.pinSetupSuccess,
            type: SnackBarType.success,
            bottomOffset: kBottomNavigationBarHeight + MediaQuery.of(context).padding.bottom + 12,
          );
          Navigator.of(context).pop(true);
        }
      } else {
        HapticFeedback.lightImpact();
        setState(() {
          _isWrongPin = true;
          _enteredPin = '';
          _firstPin = '';
          _stage = PinSetupStage.create;
        });

        Future.delayed(const Duration(milliseconds: 500), () {
          setState(() {
            _isWrongPin = false;
          });
        });

        showAppSnackBar(
          context: context,
          message: l10n.pinSetupMismatch,
          type: SnackBarType.error,
          bottomOffset: kBottomNavigationBarHeight,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 20),
                Text(
                  _stage == PinSetupStage.create ? l10n.pinSetupCreate : l10n.pinSetupConfirm,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 180),
                PinDots(
                  length: _pinLength,
                  enteredLength: _enteredPin.length,
                  shake: _isWrongPin,
                ),
                const SizedBox(height: 60),
                SizedBox(
                  width: size.width * 0.8,
                  child: PinKeypad(
                    onNumberPressed: _onNumberPressed,
                    onDeletePressed: _onDeletePressed,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
