import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:listly/core/utils/custome_snackbar.dart';
import 'package:listly/gen_l10n/app_localizations.dart';
import 'package:listly/presentation/pages/lock/widgets/pin_dot.dart';
import 'package:listly/presentation/pages/lock/widgets/pin_keypad.dart';
import 'package:listly/presentation/providers/ui/settings_provider.dart';
import 'package:provider/provider.dart';

class PinLockPage extends StatefulWidget {
  final VoidCallback onUnlock;
  final bool isVerification;

  const PinLockPage({
    super.key,
    required this.onUnlock,
    this.isVerification = false,
  });

  @override
  State<PinLockPage> createState() => _PinLockPageState();
}

class _PinLockPageState extends State<PinLockPage> {
  String _enteredPin = '';
  final int _pinLength = 4;
  bool _isWrongPin = false; 

  void _onNumberPressed(String number) {
    if (_enteredPin.length < _pinLength) {
      setState(() => _enteredPin += number);
      if (_enteredPin.length == _pinLength) {
        Future.delayed(const Duration(milliseconds: 200), _verifyPin);
      }
    }
  }

  void _onDeletePressed() {
    if (_enteredPin.isNotEmpty) {
      setState(() => _enteredPin = _enteredPin.substring(0, _enteredPin.length - 1));
    }
  }

  void _verifyPin() {
    final l10n = AppLocalizations.of(context)!;
    final settings = context.read<SettingsProvider>();

    if (_enteredPin == settings.pin) {
      widget.onUnlock();
    } else {
      showAppSnackBar(
        context: context,
        message: l10n.pinLockIncorrect,
        type: SnackBarType.error,
        bottomOffset: kBottomNavigationBarHeight,
      );

      HapticFeedback.lightImpact();

      setState(() {
        _isWrongPin = true;
        _enteredPin = '';
      });

      Future.delayed(const Duration(milliseconds: 500), () {
        setState(() {
          _isWrongPin = false;
        });
      });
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
                  l10n.pinLockTitle,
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