import 'package:flutter/material.dart';
import 'package:listly/data/models/type_model.dart';
import 'package:listly/presentation/providers/items/item_provider.dart';
import 'package:listly/presentation/providers/ui/settings_provider.dart';
import 'package:listly/presentation/providers/metadata/type_provider.dart';
import 'package:provider/provider.dart';
import 'stats_controller.dart';
import 'stats_widgets.dart';

class StatsView extends StatelessWidget {
  final StatsController controller;

  const StatsView({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    final settingsProvider = context.watch<SettingsProvider>();
    final hideAdult = settingsProvider.hideAdultContent;

    final itemProvider = context.watch<ItemProvider>();
    final typeProvider = context.watch<TypeProvider>();

    final filteredItems = hideAdult
        ? itemProvider.items.where((i) {
            final type = typeProvider.types.firstWhere(
              (t) => t.id == i.typeId,
              orElse: () => TypeModel(id: -1, name: ''),
            );
            return !type.name.toLowerCase().contains('18');
          }).toList()
        : itemProvider.items;
        
    return SafeArea(
      bottom: false,
      child: controller.isLoading
          ? StatsWidgets.buildLoadingState()
          : StatsWidgets.buildContentState(
              filteredItems: filteredItems,
              typeProvider: typeProvider,
              summaryAnimation: controller.summaryAnimation,
              chart1Animation: controller.chart1Animation,
              chart2Animation: controller.chart2Animation,
              recentItemsAnimation: controller.recentItemsAnimation,
              context: context,
            ),
    );
  }
}