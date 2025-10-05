import 'package:flutter/material.dart';
import 'package:listly/core/components/component.dart';
import 'package:listly/core/constants/colors.dart';
import 'package:listly/core/utils/app_translator.dart';
import 'package:listly/data/models/type_model.dart';
import 'package:listly/data/models/genre_model.dart';
import 'package:listly/gen_l10n/app_localizations.dart';
import 'package:listly/data/datasources/remote/filter_storage_service.dart';
import 'home_view.dart';

class FiltersSection extends StatefulWidget {
  final SortField selectedField;
  final SortOrder selectedOrder;
  final String? selectedUserStatus;
  final TypeModel? selectedType;
  final GenreModel? selectedGenre;
  final ValueChanged<SortField?> onFieldChanged;
  final ValueChanged<SortOrder?> onOrderChanged;
  final ValueChanged<String?> onUserStatusChanged;
  final ValueChanged<TypeModel?> onTypeChanged;
  final ValueChanged<GenreModel?> onGenreChanged;
  final VoidCallback onReset;
  final List<TypeModel> types;
  final List<GenreModel> genres;

  const FiltersSection({
    super.key,
    required this.selectedField,
    required this.selectedOrder,
    required this.selectedUserStatus,
    required this.selectedType,
    required this.selectedGenre,
    required this.onFieldChanged,
    required this.onOrderChanged,
    required this.onUserStatusChanged,
    required this.onTypeChanged,
    required this.onGenreChanged,
    required this.onReset,
    required this.types,
    required this.genres,
  });

  @override
  State<FiltersSection> createState() => _FiltersSectionState();
}

class _FiltersSectionState extends State<FiltersSection> {
  late SortField selectedField;
  late SortOrder selectedOrder;
  String? selectedUserStatus;
  TypeModel? selectedType;
  GenreModel? selectedGenre;
  final storage = FilterStorageService();


  @override
  void initState() {
    super.initState();
    selectedField = widget.selectedField;
    selectedOrder = widget.selectedOrder;
    selectedUserStatus = widget.selectedUserStatus;
    selectedType = widget.selectedType;
    selectedGenre = widget.selectedGenre;

    _loadSavedFilters();
  }

  Future<void> _loadSavedFilters() async {
    final saved = await storage.loadFilters(
      types: widget.types,
      genres: widget.genres,
    );

    setState(() {
      selectedField = saved['field'] ?? SortField.updated;
      selectedOrder = saved['order'] ?? SortOrder.descending;
      selectedUserStatus = saved['userStatus'];
      selectedType = saved['type'];
      selectedGenre = saved['genre'];
    });
  }

  void onFilterChanged() {
    storage.saveFilters(
      field: selectedField,
      order: selectedOrder,
      userStatus: selectedUserStatus,
      type: selectedType,
      genre: selectedGenre,
    );
  }

  void resetFilters() {
    setState(() {
      selectedField = SortField.updated;
      selectedOrder = SortOrder.descending;
      selectedUserStatus = null;
      selectedType = null;
      selectedGenre = null;
    });
    storage.clearFilters();
    widget.onReset();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final maxHeight = MediaQuery.of(context).size.height * 0.80;

    final sortOptions = [
      {'field': SortField.updated, 'order': SortOrder.descending, 'label': l10n.homeFilterSortUpdatedLatest}, 
      {'field': SortField.updated, 'order': SortOrder.ascending, 'label': l10n.homeFilterSortUpdatedOldest},
      {'field': SortField.title, 'order': SortOrder.ascending, 'label': l10n.homeFilterSortTitleAtoZ},
      {'field': SortField.title, 'order': SortOrder.descending, 'label': l10n.homeFilterSortTitleZtoA},
      {'field': SortField.rating, 'order': SortOrder.descending, 'label': l10n.homeFilterSortRatingHighest},
      {'field': SortField.rating, 'order': SortOrder.ascending, 'label': l10n.homeFilterSortRatingLowest},
      {'field': SortField.progress, 'order': SortOrder.descending, 'label': l10n.homeFilterSortProgressMost},
      {'field': SortField.progress, 'order': SortOrder.ascending, 'label': l10n.homeFilterSortProgressLeast},
    ];
    final selectedOption = sortOptions.firstWhere(
      (o) => o['field'] == selectedField && o['order'] == selectedOrder,
      orElse: () => sortOptions.first,
    );

    return Align(
      alignment: Alignment(0, 1),
      child: Container(
        margin: const EdgeInsets.all(16),
        constraints: BoxConstraints(maxHeight: maxHeight),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(20),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Column(
            children: [
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.homeFilterTitle,
                      style: TextStyle(
                        color: AppColors.blue,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    TextButton(
                      onPressed: resetFilters,
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.blue,
                      ),
                      child: Text(l10n.homeFilterReset),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),

              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomDropdown<Map<String, dynamic>>(
                        label: l10n.homeFilterSort,
                        value: selectedOption,
                        items: sortOptions
                            .map((o) => DropdownMenuItem(
                              value: o,
                              child: Text(o['label'] as String), 
                            )
                            )
                            .toList(),
                        onChanged: (val) {
                          if (val == null) return;
                          setState(() {
                            selectedField = val['field'];
                            selectedOrder = val['order'];
                          });
                          widget.onFieldChanged(val['field']);
                          widget.onOrderChanged(val['order']);
                        },
                        variant: CustomDropdownVariant.filter,
                      ),
                      const SizedBox(height: 16),

                      Text(l10n.globalStatus,
                          style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black)),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: [
                          "Plan to Watch",
                          "Plan to Read",
                          "Watching",
                          "Reading",
                          "Completed",
                          "Dropped",
                          "On Hold",
                        ].map((s) {
                          final isSelected = selectedUserStatus == s;
                          return FilterChip(
                            selected: isSelected,
                            label: Text(AppTranslator.translate(context, s )),
                            selectedColor: AppColors.blue,
                            checkmarkColor: Colors.white,
                            backgroundColor: Colors.grey.shade100,
                            onSelected: (_) {
                              setState(() => selectedUserStatus = s);
                              widget.onUserStatusChanged?.call(s); 
                            },
                            labelStyle: TextStyle(
                              color: isSelected ? Colors.white : Colors.black87,
                            ),
                          );
                        }).toList(),
                      ),

                      const SizedBox(height: 16),

                      Text(l10n.globalType,
                          style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black)),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: widget.types.map((t) {
                          final isSelected = selectedType?.id == t.id;
                          return ChoiceChip(
                            selected: isSelected,
                            label: Text(t.name),
                            checkmarkColor: Colors.white,
                            selectedColor: AppColors.blue,
                            backgroundColor: Colors.grey.shade100,
                            labelStyle: TextStyle(
                              color: isSelected ? Colors.white : Colors.black87,
                            ),
                            onSelected: (_) {
                              setState(() => selectedType = t);
                              widget.onTypeChanged(t);
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 16),

                      Text(l10n.globalGenre,
                          style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black)),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: widget.genres.map((g) {
                          final isSelected = selectedGenre?.id == g.id;
                          return FilterChip(
                            selected: isSelected,
                            label: Text(g.name),
                            checkmarkColor: Colors.white,
                            selectedColor: AppColors.blue,
                            backgroundColor: Colors.grey.shade100,
                            labelStyle: TextStyle(
                              color: isSelected ? Colors.white : Colors.black87,
                            ),
                            onSelected: (_) {
                              setState(() => selectedGenre = g);
                              widget.onGenreChanged(g);
                            },
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () {
                          onFilterChanged();
                            widget.onFieldChanged(selectedField);
                            widget.onOrderChanged(selectedOrder);
                            widget.onUserStatusChanged(selectedUserStatus);
                            widget.onTypeChanged(selectedType);
                            widget.onGenreChanged(selectedGenre);

                          Navigator.of(context).pop();
                        },
                        child: Text(
                          AppLocalizations.of(context)!.homeFilterApply,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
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
