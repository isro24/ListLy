import 'package:flutter/material.dart';
import 'package:listly/gen_l10n/app_localizations.dart';
import 'package:listly/presentation/layout/main_app_bar.dart';
import 'package:listly/presentation/providers/items/item_provider.dart';
import 'package:listly/presentation/providers/metadata/type_provider.dart';
import 'package:listly/presentation/providers/ui/scaffold_provider.dart';
import 'package:provider/provider.dart';
import 'widgets/stats_controller.dart';
import 'widgets/stats_view.dart';

class StatsPage extends StatefulWidget {
  const StatsPage({super.key});

  @override
  State<StatsPage> createState() => _StatsPageState();
}

class _StatsPageState extends State<StatsPage> with SingleTickerProviderStateMixin {
  late StatsController controller;

  @override
  void initState() {
    super.initState();
    
    controller = StatsController(
      vsync: this,
      itemProvider: context.read<ItemProvider>(),
      typeProvider: context.read<TypeProvider>(),
    );
    controller.init();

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
    controller.dispose();
    super.dispose();
  }
  
  void _updateScaffold() {
    final l10n = AppLocalizations.of(context)!;
    context.read<ScaffoldProvider>().setScaffold(
      appBar: MainAppBar(title: l10n.statsTitle),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return StatsView(controller: controller);
      },
    );
  }
}