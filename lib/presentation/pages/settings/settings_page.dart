import 'package:flutter/material.dart';
import 'package:listly/presentation/pages/settings/widgets/settings_view.dart';
import 'package:listly/presentation/providers/metadata/genre_provider.dart';
import 'package:listly/presentation/providers/metadata/item_genre_provider.dart';
import 'package:listly/presentation/providers/items/item_provider.dart';
import 'package:listly/presentation/providers/metadata/type_provider.dart';
import 'package:listly/presentation/providers/ui/settings_provider.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsProvider = context.watch<SettingsProvider>();
    
    final itemProvider = context.read<ItemProvider>();

    final genreProvider = context.read<GenreProvider>();

    final itemGenreProvider = context.read<ItemGenreProvider>();

    final typeProvider = context.read<TypeProvider>(); 

    return SettingsView(
      settingsProvider: settingsProvider,
      itemProvider: itemProvider,
      genreProvider: genreProvider,
      itemGenreProvider: itemGenreProvider,
      typeProvider: typeProvider,
    );
  }
}