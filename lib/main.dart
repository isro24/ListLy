import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:listly/data/datasources/local/genre_dao.dart';
import 'package:listly/data/datasources/local/item_genre_dao.dart';
import 'package:listly/data/datasources/local/item_dao.dart';
import 'package:listly/data/datasources/local/type_dao.dart';
import 'package:listly/data/repository/genre_repository.dart';
import 'package:listly/data/repository/item_genre_repository.dart';
import 'package:listly/data/repository/item_repository.dart';
import 'package:listly/data/repository/type_repository.dart';
import 'package:listly/presentation/providers/auth/auth_provider.dart';
import 'package:listly/presentation/providers/metadata/genre_provider.dart';
import 'package:listly/presentation/providers/metadata/item_genre_provider.dart';
import 'package:listly/presentation/providers/items/item_provider.dart';
import 'package:listly/presentation/providers/ui/scaffold_provider.dart';
import 'package:listly/presentation/providers/ui/selection_provider.dart';
import 'package:listly/presentation/providers/ui/settings_provider.dart';
import 'package:listly/presentation/providers/metadata/type_provider.dart';
import 'package:listly/router/app_router.dart';
import 'package:listly/data/datasources/remote/image_storage_service.dart';
import 'package:provider/provider.dart';
import 'package:listly/core/theme/app_theme.dart';
import 'package:listly/gen_l10n/app_localizations.dart';
import 'package:listly/core/config/app_styles.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  SystemChrome.setSystemUIOverlayStyle(defaultSystemUiStyle);

  final itemDao = ItemDao(); 
  final typeDao = TypeDao();
  final genreDao = GenreDao(); 
  final itemGenreDao = ItemGenreDao();
  final imageStorageService = ImageStorageService();

  final itemRepository = ItemRepository(itemDao, imageStorageService);
  final typeRepository = TypeRepository(typeDao);
  final genreRepository = GenreRepository(genreDao);
  final itemGenreRepository = ItemGenreRepository(itemGenreDao);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ItemProvider(itemRepository)),
        ChangeNotifierProvider(create: (_) => TypeProvider(typeRepository)),
        ChangeNotifierProvider(create: (_) => GenreProvider(genreRepository)),
        ChangeNotifierProvider(create: (_) => ItemGenreProvider(itemGenreRepository)),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => SelectionProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ScaffoldProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settingsProvider, _) {
        return MaterialApp.router(
          title: "ListLy",
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: settingsProvider.themeMode,
          locale: settingsProvider.locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: appRouter,
        );
      },
    );
  }
}
