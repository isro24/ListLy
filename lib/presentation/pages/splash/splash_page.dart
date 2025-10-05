import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:listly/core/constants/colors.dart';
import 'package:listly/presentation/providers/items/item_provider.dart';
import 'package:listly/presentation/providers/ui/settings_provider.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {

    final settingsProvider = context.read<SettingsProvider>();
    final itemProvider = context.read<ItemProvider>();
    
    await itemProvider.loadItems();

    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      if (settingsProvider.appLocked && settingsProvider.pin != null) {
        context.go('/lockscreen');
      } else {
        context.go('/home');
      }
    }
  }

 @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Shimmer.fromColors(
              baseColor: AppColors.blue,
              highlightColor: Colors.white,
              child: Image.asset(
                'assets/images/logo.png',
                width: 200,
                height: 200,
              ),
            ),
          ],
        ),
      ),
    );
  }
}