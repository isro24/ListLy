import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:listly/core/constants/colors.dart';
import 'package:listly/core/utils/confirm_delete_dialog.dart';
import 'package:listly/core/utils/custome_snackbar.dart';
import 'package:listly/core/utils/show_dialog_with_transparent_navbar.dart';
import 'package:listly/data/models/item_model.dart';
import 'package:listly/presentation/layout/second_app_bar.dart';
import 'package:listly/presentation/pages/home/detail/widgets/detail_section.dart';
import 'package:listly/presentation/providers/items/detail_provider.dart';
import 'package:listly/presentation/providers/metadata/genre_provider.dart';
import 'package:listly/presentation/providers/metadata/item_genre_provider.dart';
import 'package:listly/presentation/providers/items/item_provider.dart';
import 'package:listly/presentation/providers/metadata/type_provider.dart';
import 'package:provider/provider.dart';
import 'package:listly/gen_l10n/app_localizations.dart';

import 'widgets/app_bar_action_button.dart';
import 'widgets/detail_header_image.dart';

class DetailItemPage extends StatelessWidget {
  final ItemModel item;
  const DetailItemPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => DetailProvider(
        item: item,
        itemProvider: ctx.read<ItemProvider>(),
        typeProvider: ctx.read<TypeProvider>(),
        genreProvider: ctx.read<GenreProvider>(),
        itemGenreProvider: ctx.read<ItemGenreProvider>(),
      ),
      child: const _DetailView(),
    );
  }
}

class _DetailView extends StatelessWidget {
  const _DetailView();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DetailProvider>();
    final item = provider.item;
    final l10n = AppLocalizations.of(context)!;

    if (item == null) {
      return const Scaffold(
        backgroundColor: Color(0xFFF8FAFC),
        body: Center(child: CircularProgressIndicator(color: AppColors.blue)),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: SecondAppBar(
        title: "Detail",
        actions: [
          AppBarActionButton(
            icon: Icons.edit_outlined,
            onPressed: () => context.push('/form', extra: item),
          ),
          const SizedBox(width: 8),
          AppBarActionButton(
            icon: Icons.delete_outline,
            onPressed: () async {
              final provider = context.read<DetailProvider>();
              final itemTitle = provider.item.title;

              final bool? didConfirm = await showDialogWithTransparentNavBar<bool>(
                context: context,
                builder: (_) => ConfirmDeleteDialog(
                  title: l10n.confirmDeleteTitle,
                  message: l10n.confirmDeleteSingleItem(itemTitle),
                ),
              );

              if (didConfirm == true && context.mounted) {
                await provider.deleteItem();
                
                if (context.mounted) {
                  showAppSnackBar(
                    context: context,
                    message: l10n.snackbarSingleDeleteSuccess,
                    type: SnackBarType.success,
                    bottomOffset: kBottomNavigationBarHeight + MediaQuery.of(context).padding.bottom + 8,
                  );
                  GoRouter.of(context).pop();
                }
              }
            },            
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: SafeArea(
        child: provider.isLoading
            ? const Center(child: CircularProgressIndicator(color: AppColors.blue))
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DetailHeaderImage(item: item),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          DetailHeaderTitle(item: item, l10n: l10n, provider: provider,),                          
                          const SizedBox(height: 16),
                          MainInfoSection(provider: provider, l10n: l10n),
                          const SizedBox(height: 20),
                          ProgressSection(item: item, l10n: l10n),
                          if (item.description != null && item.description!.isNotEmpty)
                          DescriptionSection(item: item, l10n: l10n),
                          if (item.note != null && item.note!.isNotEmpty)
                          NoteSection(item: item, l10n: l10n),
                          const SizedBox(height: 16),
                          MetadataSection(item: item, l10n: l10n),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}