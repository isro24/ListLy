import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:listly/core/config/app_styles.dart';
import 'package:listly/core/constants/colors.dart';
import 'package:listly/core/utils/custome_snackbar.dart';
import 'package:listly/core/utils/show_dialog_with_transparent_navbar.dart';
import 'package:listly/presentation/layout/main_app_bar.dart';
import 'package:listly/presentation/pages/home/main/widgets/filter_section.dart';
import 'package:listly/presentation/pages/home/main/widgets/item_list.dart';
import 'package:listly/data/models/item_model.dart';
import 'package:listly/data/models/type_model.dart';
import 'package:listly/data/models/genre_model.dart';
import 'package:listly/presentation/providers/metadata/item_genre_provider.dart';
import 'package:listly/presentation/providers/items/item_provider.dart';
import 'package:listly/presentation/providers/ui/scaffold_provider.dart';
import 'package:listly/presentation/providers/ui/selection_provider.dart';
import 'package:listly/presentation/providers/ui/settings_provider.dart';
import 'package:listly/presentation/providers/metadata/type_provider.dart';
import 'package:listly/presentation/providers/metadata/genre_provider.dart';
import 'package:listly/data/datasources/remote/filter_storage_service.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:listly/gen_l10n/app_localizations.dart';

enum SortField { title, rating, progress, updated, releaseDate }
enum SortOrder { ascending, descending }

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  SortField selectedField = SortField.updated;
  SortOrder selectedOrder = SortOrder.descending;
  String? selectedOriginalStatus; 
  String? selectedUserStatus;     
  TypeModel? selectedType;
  GenreModel? selectedGenre;

  final _filterStorage = FilterStorageService();

  bool _isSearching = false;
  String _searchQuery = '';
  final _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  late ScrollController _scrollController;
  bool _fabVisible = true;

  Map<int, List<int>> itemGenreMap = {};

  @override
  void initState() {
    super.initState();

  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: Colors.white,
    systemNavigationBarIconBrightness: Brightness.dark,
  ));
    Future.microtask(() async{
      if (!mounted) return;
      
      final typeProvider = context.read<TypeProvider>();
      final genreProvider = context.read<GenreProvider>();

      final saved = await _filterStorage.loadFilters(
        types: typeProvider.types,
        genres: genreProvider.genres,
      );

      setState(() {
        selectedField = saved['field'] ?? SortField.updated;
        selectedOrder = saved['order'] ?? SortOrder.descending;
        selectedUserStatus = saved['userStatus'];
        selectedType = saved['type'];
        selectedGenre = saved['genre'];
      });

      if (!mounted) return;

      context.read<ItemProvider>().loadItems();
      context.read<TypeProvider>().loadTypes();
      context.read<GenreProvider>().loadGenres();
      context.read<ItemGenreProvider>().loadAllItemGenres();
    });

    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);
  }
  
  @override
  void dispose() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<ScaffoldProvider>().clear();
    });    
    _scrollController.dispose();
    _searchController.dispose();
    _searchFocusNode.dispose();

    super.dispose();
  }

  void _updateScaffold() {
    final itemsToShow = _applyFilterSort(
      context.read<ItemProvider>().items,
      context.read<TypeProvider>().types,
      context.read<GenreProvider>().genres,
      context.read<SettingsProvider>().hideAdultContent,
      _searchQuery,
    );

    context.read<ScaffoldProvider>().setScaffold(
          appBar: _isSearching
              ? _buildSearchAppBar(context)
              : _buildMainAppBar(context, itemsToShow),
        
        );
  }

  void _scrollListener() {
    if (_scrollController.position.userScrollDirection ==
        ScrollDirection.reverse) {
      if (_fabVisible) setState(() => _fabVisible = false);
    } else if (_scrollController.position.userScrollDirection ==
        ScrollDirection.forward) {
      if (!_fabVisible) setState(() => _fabVisible = true);
    }
  }

  void _showEditProgressDialog(ItemModel item) {
    final controller = TextEditingController(text: item.lastProgress.toString());
    final itemProvider = context.read<ItemProvider>();
    final l10n = AppLocalizations.of(context)!;
    final itemTitle = item.title;
    showDialogWithTransparentNavBar(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          l10n.homeDialogEditProgressTitle(itemTitle),
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              autofocus: true,
              decoration: InputDecoration(
                labelText: l10n.homeDialogEditProgressLabel,
                hintText: l10n.homeDialogEditProgressHint,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text(
              l10n.globalCancel,
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () {
              final newProgress = int.tryParse(controller.text);
              if (newProgress != null && newProgress >= 0) {
                final updatedItem = item.copyWith(lastProgress: newProgress);
                itemProvider.updateItem(updatedItem);
                context.pop();
                showAppSnackBar(
                  context: context,
                  message: l10n.progressUpdated,
                  type: SnackBarType.success,
                );
              } else {
                showAppSnackBar(
                  context: context,
                  message: l10n.progressFailed,
                  type: SnackBarType.error,
                );
              }
            },
            child: Text(l10n.globalSave, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
  void _resetFilters() async{
    await _filterStorage.clearFilters();
    setState(() {
      selectedField = SortField.updated;
      selectedOrder = SortOrder.ascending;
      selectedUserStatus = null;
      selectedOriginalStatus = null;
      selectedType = null;
      selectedGenre = null;
    });
  }

  List<ItemModel> _applyFilterSort(
  List<ItemModel> items,
  List<TypeModel> types,
  List<GenreModel> genres,
  bool hideAdultContent,
  String searchQuery,
) {
  var filtered = [...items];

  if (selectedUserStatus != null) {
    filtered = filtered.where((i) => i.statusUser == selectedUserStatus).toList();
  }

  if (selectedOriginalStatus != null) {
    filtered = filtered.where((i) => i.statusOriginal == selectedOriginalStatus).toList();
  }

  if (selectedType != null) {
    filtered = filtered.where((i) => i.typeId == selectedType!.id).toList();
  }

  if (selectedGenre != null) {
    filtered = filtered
        .where((i) => itemGenreMap[i.id]?.contains(selectedGenre!.id) ?? false)
        .toList();
  }

  if (hideAdultContent) {
    final adultType = types
        .where((t) => t.name.toLowerCase().contains('18'))
        .map((t) => t.id)
        .toSet();
    filtered = filtered.where((i) => !adultType.contains(i.typeId)).toList();
  }

  if (searchQuery.isNotEmpty) {
    filtered = filtered
        .where((item) => item.title.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();
  }

  int Function(ItemModel, ItemModel) compare;
  switch (selectedField) {
    case SortField.title:
      compare = (a, b) => a.title.compareTo(b.title);
      break;
    case SortField.rating:
      compare = (a, b) => (a.rating ?? 0).compareTo(b.rating ?? 0);
      break;
    case SortField.progress:
      compare = (a, b) => a.lastProgress.compareTo(b.lastProgress);
      break;
    case SortField.updated:
      compare = (a, b) =>
          (a.updatedAt ?? DateTime(2000)).compareTo(b.updatedAt ?? DateTime(2000));
      break;
    case SortField.releaseDate:
      compare = (a, b) {
        final aDate = a.releasedDay != null ? DateTime.tryParse(a.releasedDay!) : null;
        final bDate = b.releasedDay != null ? DateTime.tryParse(b.releasedDay!) : null;
        if (aDate == null && bDate == null) return 0;
        if (aDate == null) return 1;
        if (bDate == null) return -1;
        return aDate.compareTo(bDate);
      };
      break;
  }

  filtered.sort(compare);
  if (selectedOrder == SortOrder.descending) {
    filtered.sort((a, b) => compare(b, a));
  }

  filtered.sort((a, b) {
    if (a.isPinned && !b.isPinned) return -1;
    if (!a.isPinned && b.isPinned) return 1;
    return selectedOrder == SortOrder.descending ? compare(b, a) : compare(a, b);
  });

  return filtered;
}


  PreferredSizeWidget _buildMainAppBar(
    BuildContext context,
    List<ItemModel> itemsToShow,
  ) {
    final selectionProvider = context.watch<SelectionProvider>();
    final l10n = AppLocalizations.of(context)!;
    final itemTerpilih = selectionProvider.selectedItems.length;

    return MainAppBar(
      title: selectionProvider.inSelectionMode
          ? l10n.homeAppBarItemsSelected(itemTerpilih)
          : "ListLy",
      leading: selectionProvider.inSelectionMode
          ? IconButton(
              icon: const Icon(Icons.close, color: AppColors.white),
              onPressed: () =>
                  context.read<SelectionProvider>().clearSelection(),
            )
          : null,
      actions: selectionProvider.inSelectionMode
          ? [
              _buildAppBarAction(
                icon: Icons.library_add_check_outlined,
                onTap: () {
                  final allItemIds =
                      itemsToShow.map((item) => item.id!).toSet();
                  context.read<SelectionProvider>().selectAll(allItemIds);
                },
              ),
            ]
          : [
              _buildAppBarAction(
                icon: Icons.search,
                onTap: () {
                  setState(() => _isSearching = true);
                  Future.delayed(Duration(milliseconds: 100), () {
                    _searchFocusNode.requestFocus();
                  });
                },
              ),
              _buildAppBarAction(
                icon: Icons.tune,
                onTap: _showFilterModal,
              ),
            ],
    );
  }

  PreferredSizeWidget _buildSearchAppBar(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return PreferredSize(
      preferredSize: const Size.fromHeight(56),
      child: AppBar(
        backgroundColor: AppColors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () {
            setState(() {
              _isSearching = false;
              _searchQuery = '';
              _searchController.clear();
            });
          },
        ),
        title: Container(
          height: 45,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            controller: _searchController,
            focusNode: _searchFocusNode,
            autofocus: true,
            style: const TextStyle(color: Colors.black87, fontSize: 16),
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              hintText: l10n.homeSearchHint,
              hintStyle: const TextStyle(color: Colors.grey),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.only(top: 10),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear, color: Colors.grey),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                    )
                  : null,
            ),
            onChanged: (query) => setState(() => _searchQuery = query),
          ),
        ),
      ),
    );
  }

void _showFilterModal() {
  final settingsProvider = context.read<SettingsProvider>();
  final typeProvider = context.read<TypeProvider>();
  final genreProvider = context.read<GenreProvider>();
  final allTypes = typeProvider.types;
  final allGenres = genreProvider.genres;

  List<TypeModel> typesForFilter;
  if (settingsProvider.hideAdultContent) {
    typesForFilter = allTypes
        .where((type) => !type.name.toLowerCase().contains('18+'))
        .toList();
    if (selectedType != null &&
        selectedType!.name.toLowerCase().contains('18+')) {
      Future.microtask(() => setState(() => selectedType = null));
    }
  } else {
    typesForFilter = allTypes;
  }

  final maxHeight = MediaQuery.of(context).size.height * 1;

  Future.delayed(const Duration(milliseconds: 100), () {
    SystemChrome.setSystemUIOverlayStyle(transparentSystemUiStyle);
  });

  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: "Filter",
    barrierColor: Colors.black.withOpacity(0.4),
    transitionDuration: const Duration(milliseconds: 2000),
    pageBuilder: (context, animation, secondaryAnimation) {
      return Align(
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 40),
          child: Material(
            color: Colors.transparent,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 1),
                end: Offset.zero,
              ).animate(CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
                reverseCurve: Curves.easeInCubic,
              )),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => context.pop(),
                child: DraggableScrollableSheet(
                  initialChildSize: 0.9,
                  minChildSize: 0.85,
                  maxChildSize: 0.9,
                  builder: (context, scrollController) => Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      margin: const EdgeInsets.all(4),
                      constraints: BoxConstraints(maxHeight: maxHeight),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: FiltersSection(
                          selectedField: selectedField,
                          selectedOrder: selectedOrder,
                          selectedUserStatus: selectedUserStatus,
                          selectedType: selectedType,
                          selectedGenre: selectedGenre,
                          onFieldChanged: (val) =>
                              setState(() => selectedField = val!),
                          onOrderChanged: (val) =>
                              setState(() => selectedOrder = val!),
                          onUserStatusChanged: (val) => setState(() => 
                              selectedUserStatus = val),  
                          onTypeChanged: (val) =>
                              setState(() => selectedType = val),
                          onGenreChanged: (val) =>
                              setState(() => selectedGenre = val),
                          onReset: _resetFilters,
                          types: typesForFilter,
                          genres: allGenres,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    },
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  ).then((_) {
    setState(() {});
    Future.delayed(const Duration(milliseconds: 300), () {
      SystemChrome.setSystemUIOverlayStyle(defaultSystemUiStyle);
    });  });
}


  Widget _buildAppBarAction({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Icon(icon, color: AppColors.white),
        ),
      ),
    );
  }

Widget _buildAddButton(BuildContext context) {
  return Material(
    color: Colors.transparent,
    child: ClipOval( 
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [AppColors.blue, AppColors.blue.withAlpha(200)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.blue.withAlpha(100),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipOval(
         child: Material(
          color: Colors.transparent, 
          child: InkWell(
            splashColor: Colors.white.withAlpha(76), 
            onTap: () async {
              await context.push("/form");
              context.read<ItemProvider>().loadItems();
            },
            child: const SizedBox(
              width: 56.0, 
              height: 56.0,
              child: Icon(
                Icons.add_rounded, 
                color: AppColors.white, 
                size: 38
              ),
            ),
          ),
        ),
    ),
      ),
    ),
  );
}

    void _checkScrollabilityAndShowFab() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _scrollController.hasClients) {
          if (_scrollController.position.maxScrollExtent <= 0) {
            if (!_fabVisible) {
              setState(() => _fabVisible = true);
            }
          }
        }
      });
    }

  @override
  Widget build(BuildContext context) {
      _updateScaffold();
    final itemProvider = context.watch<ItemProvider>();
    final typeProvider = context.watch<TypeProvider>();
    final genreProvider = context.watch<GenreProvider>();
    final itemGenreProvider = context.watch<ItemGenreProvider>();
    final settingsProvider = context.watch<SettingsProvider>();
    final selectionProvider = context.watch<SelectionProvider>();

    itemGenreMap = itemGenreProvider.itemGenres;

    final itemsToShow = _applyFilterSort(
      itemProvider.items,
      typeProvider.types,
      genreProvider.genres,
      settingsProvider.hideAdultContent,
      _searchQuery,
    );

    _checkScrollabilityAndShowFab();

    return Scaffold(
    body: SafeArea(
      bottom: false,
      child: ItemList(
        items: itemsToShow,
        scrollController: _scrollController,
        selectedIds: selectionProvider.selectedItems,
        onTap: (item) async {
           await Future.delayed(const Duration(milliseconds: 150));
          if (!context.mounted) return;
          if (selectionProvider.inSelectionMode) {
            context.read<SelectionProvider>().toggleItem(item.id!);
          } else {
            context.push('/detail', extra: item);
          }
        },
        onLongPress: (item) {
          context.read<SelectionProvider>().toggleItem(item.id!);
        },
        onEditProgress: _showEditProgressDialog,
      ),
    ),
    floatingActionButton: (selectionProvider.inSelectionMode || _isSearching)
      ? null
      : AnimatedSlide(
          duration: const Duration(milliseconds: 2000),
          offset: _fabVisible ? Offset.zero : const Offset(0, 2),
          child: _buildAddButton(context),
        ),

    );
  }
}