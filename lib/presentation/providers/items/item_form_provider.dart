import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:listly/core/config/app_styles.dart';
import 'package:listly/data/datasources/remote/tmdb_services.dart';
import 'package:listly/data/models/item_model.dart';
import 'package:listly/data/models/type_model.dart';
import 'package:listly/gen_l10n/app_localizations.dart';
import 'package:listly/presentation/providers/metadata/genre_provider.dart';
import 'package:listly/presentation/providers/metadata/item_genre_provider.dart';
import 'package:listly/presentation/providers/items/item_provider.dart';
import 'package:listly/presentation/providers/ui/settings_provider.dart';
import 'package:listly/presentation/providers/metadata/type_provider.dart';
import 'package:listly/data/datasources/remote/anilist_service.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:listly/router/app_router.dart';

enum SaveResult { success, duplicate, error }

class ItemFormProvider with ChangeNotifier {
  // Dependencies & Constructor
  final ItemProvider _itemProvider;
  final GenreProvider _genreProvider;
  final ItemGenreProvider _itemGenreProvider;
  final SettingsProvider _settingsProvider;
  final TypeProvider _typeProvider;
  final ItemModel? initialItem;

  ItemFormProvider({
    this.initialItem,
    required ItemProvider itemProvider,
    required GenreProvider genreProvider,
    required ItemGenreProvider itemGenreProvider,
    required SettingsProvider settingsProvider,
    required TypeProvider typeProvider,
  })  : _itemProvider = itemProvider,
        _genreProvider = genreProvider,
        _itemGenreProvider = itemGenreProvider,
        _typeProvider = typeProvider,
        _settingsProvider = settingsProvider {
    initialize();
  }

  // Constants
  static const List<String> _readTypes = [ "Manhwa", "Manga", "Manhua", "Manhwa 18+", "Manga 18+" ];
  static const List<String> _watchTypes = [ "Film", "K-Drama", "J-Drama", "Donghua", "Anime", "Anime 18+"];
  static const List<String> _globalStatusOptions = [ "On Hold", "Completed", "Dropped" ];
  
  // API Mapping Constants
  static const List<String> _aniListTypes = ["Anime", "Manga", "Manhwa", "Manhua", "Manhwa 18+", "Manga 18+", "Donghua", "Anime 18+"];
  static const List<String> _tmdbTypes = ["Film", "K-Drama", "J-Drama"];

  // Form State
  final formKey = GlobalKey<FormState>();
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late TextEditingController progressNumberController;
  late TextEditingController noteController;

  int? selectedType;
  String selectedUserStatus = "";
  String? selectedOriginalStatus;
  double? selectedRating;
  String progressType = "Chapter";
  File? selectedImage;
  File? selectedBannerImage;
  String? selectedReleaseDay;
  List<int> selectedGenres = [];

  // API Fetch State
  String? _fetchedSourceId;
  String? _fetchedSource;
  bool _didFetchData = false;

  // UI State
  bool isGenresLoading = false;
  bool isFetchingAniList = false;
  bool _isSaving = false;
  bool get isSaving => _isSaving;
  bool get isEditMode => initialItem != null;

  // Dropdown Options
  List<String> statusUserOptions = [];
  final List<String> statusOriginalOptions = const ["Ongoing", "Finished", "Upcoming"];
  final List<String> progressTypeOptions = const ["Episode", "Chapter"];
  final List<String> releaseDayOptions = const ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"];

  // Initialization
  void initialize() {
    titleController = TextEditingController(text: initialItem?.title ?? '');
    descriptionController = TextEditingController(text: AniListService.cleanDescription(initialItem?.description ?? ''));
    progressNumberController = TextEditingController(
        text: (initialItem?.lastProgress ?? 0) > 0
            ? initialItem!.lastProgress.toString()
            : '');
    noteController = TextEditingController(text: initialItem?.note ?? '');

    selectedType = initialItem?.typeId;
    selectedUserStatus = initialItem?.statusUser ?? "";
    selectedOriginalStatus = initialItem?.statusOriginal;
    selectedRating = initialItem?.rating;
    selectedReleaseDay = initialItem?.releasedDay;
    _fetchedSourceId = initialItem?.sourceId;
    _fetchedSource = initialItem?.source;

    if (initialItem?.image != null && initialItem!.image!.isNotEmpty) {
      selectedImage = File(initialItem!.image!);
    }
    if (initialItem?.bannerImage != null &&
        initialItem!.bannerImage!.isNotEmpty) {
      selectedBannerImage = File(initialItem!.bannerImage!);
    }

    if (isEditMode && _settingsProvider.hideAdultContent) {
      final initialTypeName = _typeProvider.types
          .firstWhere((t) => t.id == initialItem!.typeId,
              orElse: () => TypeModel(id: -1, name: ''))
          .name;
      if (initialTypeName.toLowerCase().contains('18+')) {
        selectedType = null;
      }
    }

    if (isEditMode) {
      _loadInitialGenres();
    }
    _updateStatusUserOptions();
    _updateProgressType();
  }

  // --- Main Fetch Method ---
  Future<bool> fetchFromApi() async {
    if (titleController.text.trim().isEmpty) return false;

    if (selectedType == null) {
      formKey.currentState?.validate();
      return false; 
    }

    final typeName = _typeProvider.types.firstWhere((t) => t.id == selectedType).name;

    if (_aniListTypes.contains(typeName)) {
      return await _fetchFromAniList();
    } else if (_tmdbTypes.contains(typeName)) {
      return await _fetchFromTMDB();
    }

    return false;
  }

  Future<bool> _fetchFromAniList() async {
    isFetchingAniList = true;
    notifyListeners();

    try {
      final params = _prepareAniListRequestParams();


      final result = await AniListService.fetchFromAniList(
        titleController.text.trim(),
        type: params['type'],
        isAdult: params['isAdult'],
        countryCode: params['countryCode'],
      );

      if (result == null) return false;
      if (isEditMode && !await _confirmDataReplacement()) return false;

      await _applyApiData(result);

      return true;
    } catch (e, s) {
      debugPrint('Error fetching from AniList: $e\n$s');
      return false;
    } finally {
      isFetchingAniList = false;
      notifyListeners();
      formKey.currentState?.validate();
    }
  }

  Future<bool> _fetchFromTMDB() async {
    isFetchingAniList = true;
    notifyListeners();

    try {
      Map<String, dynamic>? data;

      final typeName = _typeProvider.types
          .firstWhere((t) => t.id == selectedType,
              orElse: () => TypeModel(id: -1, name: ''))
          .name;

      if (typeName == "Film") {
        final searchResults = await TMDBService.searchMovie(titleController.text.trim());
        if (searchResults.isEmpty) return false;
        final movieId = searchResults.first['id'];
        data = await TMDBService.getMovieDetail(movieId);

      } else if (["J-Drama", "K-Drama"].contains(typeName)) {
        final searchResults = await TMDBService.searchTv(titleController.text.trim());
        if (searchResults.isEmpty) return false;

        final String countryCode = (typeName == "K-Drama") ? "KR" : "JP";

        final filteredResult = searchResults.firstWhere(
          (result) => (result['origin_country'] as List).contains(countryCode),
          orElse: () => null, 
        );

        if (filteredResult == null) return false;

        final tvId = filteredResult['id'];
        data = await TMDBService.getTvDetail(tvId);
      }

      if (data != null) {
        if (isEditMode && !await _confirmDataReplacement()) return false;
        await _applyTmdbApiData(data);
        return true;
      }
    } catch (e) {
      debugPrint("TMDB fetch error: $e");
    } finally {
      isFetchingAniList = false;
      notifyListeners();
    }

    return false;
  }

  // --- Helper Methods for API Fetching ---
  Map<String, dynamic> _prepareAniListRequestParams() {
    String? aniListType;
    bool isAdult = false;
    String? countryCode;
    final selectedTypeName = _typeProvider.types
        .firstWhere((t) => t.id == selectedType,
            orElse: () => _typeProvider.types.first)
        .name
        .toLowerCase();

    if (selectedTypeName.contains('anime') || selectedTypeName.contains('donghua')) {
      aniListType = "ANIME";
    } else if (selectedTypeName.contains('manga') ||
        selectedTypeName.contains('manhwa') ||
        selectedTypeName.contains('manhua')) {
      aniListType = "MANGA";
    }
    if (selectedTypeName.contains('18+')) {
      isAdult = true;
    }

    if (selectedTypeName.contains('manhwa')) {
      countryCode = "KR"; 
    } else if (selectedTypeName.contains('manhua') || selectedTypeName.contains('donghua')) {
      countryCode = "CN"; 
    } else if (selectedTypeName.contains('manga') || selectedTypeName.contains('anime')) {
      countryCode = "JP"; 
    }

    return {'type': aniListType, 'isAdult': isAdult, 'countryCode': countryCode};
  }

  Future<bool> _confirmDataReplacement() async {
    final l10n = AppLocalizations.of(navigatorKey.currentContext!)!;
    SystemChrome.setSystemUIOverlayStyle(transparentSystemUiStyle);
    final shouldReplace = await showDialog<bool>(
          context: navigatorKey.currentContext!,
          builder: (context) => AlertDialog(
            title: Text(l10n.replaceDataTitle),
            content: Text(l10n.replaceDataContent),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: Text(l10n.globalCancel)),
              ElevatedButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: Text(l10n.globalContinue)),
            ],
          ),
        ) ??
        false;

    if (!shouldReplace) {
      SystemChrome.setSystemUIOverlayStyle(defaultSystemUiStyle);
    }
    return shouldReplace;
  }

  Future<void> _applyApiData(Map<String, dynamic> result) async {
    _fetchedSourceId = result['id']?.toString();
    _fetchedSource = 'AniList';
    _didFetchData = true;

    switch (result['status']?.toString()) {
      case 'RELEASING':
        selectedOriginalStatus = 'Ongoing';
        break;
      case 'FINISHED':
        selectedOriginalStatus = 'Finished';
        break;
      case 'NOT_YET_RELEASED':
        selectedOriginalStatus = 'Upcoming';
        break;
      default:
        selectedOriginalStatus = null;
    }

    final cleanedDescription =
        AniListService.cleanDescription(result['description'] ?? '');
    descriptionController.text =
        await AniListService.translateToIndonesian(cleanedDescription);

    if (result['averageScore'] != null) {
      selectedRating = (result['averageScore'] as int) / 10.0;
    }

    if (result['genres'] != null) {
      final anilistGenres = result['genres'] as List<dynamic>;
      selectedGenres = _genreProvider.genres
          .where((g) => anilistGenres.contains(g.name))
          .map((g) => g.id!)
          .toList();
    }

    await _downloadImagesFromApi(result);
    notifyListeners();
  }

  Future<void> _applyTmdbApiData(Map<String, dynamic> result) async {
    _fetchedSourceId = result['id']?.toString();
    _fetchedSource = 'TMDB';
    _didFetchData = true;

    final status = result['status']?.toString().toLowerCase();
    switch (status) {
      case 'released':
      case 'ended':
        selectedOriginalStatus = 'Finished';
        break;
      case 'returning series':
      case 'in production':
      case 'post production':
        selectedOriginalStatus = 'Ongoing';
        break;
      case 'planned':
        selectedOriginalStatus = 'Upcoming';
        break;
      default:
        selectedOriginalStatus = null;
    }

    final overview = result['overview'] ?? '';
    if (overview.isNotEmpty) {
      descriptionController.text =
          await AniListService.translateToIndonesian(overview);
    } else {
      descriptionController.text = '';
    }

    if (result['vote_average'] != null) {
      selectedRating = (result['vote_average'] as num).toDouble();
    }

    if (result['genres'] != null) {
      final tmdbGenres =
          (result['genres'] as List).map((g) => g['name'].toString()).toList();

      selectedGenres = _genreProvider.genres
          .where((g) =>
              tmdbGenres.any((name) => name.toLowerCase() == g.name.toLowerCase()))
          .map((g) => g.id!)
          .toList();
    }

    final posterPath = result['poster_path'];
    if (posterPath != null) {
      final imageUrl = "https://image.tmdb.org/t/p/w500$posterPath";
      selectedImage = await _downloadFile(imageUrl, 'tmdb_');
    }

    final backdropPath = result['backdrop_path'];
    if (backdropPath != null) {
      final bannerUrl = "https://image.tmdb.org/t/p/w780$backdropPath";
      selectedBannerImage = await _downloadFile(bannerUrl, 'tmdb_banner_');
    }
    
    notifyListeners();
  }
  
  Future<void> _downloadImagesFromApi(Map<String, dynamic> result) async {
    final coverImage = result['coverImage'];
    if (coverImage != null) {
      final imageUrl = coverImage['extraLarge'] ?? coverImage['large'];
      if (imageUrl != null) {
        selectedImage = await _downloadFile(imageUrl, 'anilist_');
      }
    }
    final bannerImageUrl = result['bannerImage'];
    if (bannerImageUrl != null) {
      selectedBannerImage =
          await _downloadFile(bannerImageUrl, 'anilist_banner_');
    }
  }
  
  Future<File?> _downloadFile(String url, String prefix) async {
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final tempDir = await getTemporaryDirectory();
        final file = File(
            '${tempDir.path}/${prefix}${DateTime.now().millisecondsSinceEpoch}.jpg');
        await file.writeAsBytes(response.bodyBytes);
        debugPrint('Successfully downloaded image: $url');
        return file;
      }
    } catch (e, s) {
      debugPrint('Error downloading file from $url: $e\n$s');
    }
    return null;
  }
  
  List<TypeModel> getTypesForDropdown() {
    return _settingsProvider.hideAdultContent
        ? _typeProvider.types
            .where((type) => !type.name.toLowerCase().contains('18+'))
            .toList()
        : _typeProvider.types;
  }

  void _updateProgressType() {
    if (selectedType == null) {
      progressType = "Chapter";
      return;
    }

    final typeName = _typeProvider.types.firstWhere((t) => t.id == selectedType).name;

    if (_watchTypes.contains(typeName)) {
      progressType = "Episode";
    } else {
      progressType = "Chapter";
    }
  }

  Future<void> _loadInitialGenres() async {
    isGenresLoading = true;
    notifyListeners();
    selectedGenres =
        await _itemGenreProvider.repository.getGenresByItem(initialItem!.id!);
    isGenresLoading = false;
    notifyListeners();
  }

  void onTypeChanged(int? value) {
    if (selectedType == value) return;
    selectedType = value;
    _updateStatusUserOptions();
    _updateProgressType();
    notifyListeners();
  }

  void _updateStatusUserOptions() {
    if (selectedType == null) {
      statusUserOptions = [];
      selectedUserStatus = "";
      return;
    }

    final typeName =
        _typeProvider.types.firstWhere((t) => t.id == selectedType).name;
    List<String> newStatusUserOptions = [];

    if (_readTypes.contains(typeName)) {
      newStatusUserOptions = ["Plan to Read", "Reading", ..._globalStatusOptions];
    } else if (_watchTypes.contains(typeName)) {
      newStatusUserOptions = ["Plan to Watch", "Watching", ..._globalStatusOptions];
    }

    if (!newStatusUserOptions.contains(selectedUserStatus)) {
      switch (selectedUserStatus) {
        case "Watching":
          selectedUserStatus = "Reading";
          break;
        case "Plan to Watch":
          selectedUserStatus = "Plan to Read";
          break;
        case "Reading":
          selectedUserStatus = "Watching";
          break;
        case "Plan to Read":
          selectedUserStatus = "Plan to Watch";
          break;
        default:
          selectedUserStatus =
              newStatusUserOptions.isNotEmpty ? newStatusUserOptions.first : "";
      }
    }

    statusUserOptions = newStatusUserOptions;
    if (!statusUserOptions.contains(selectedUserStatus)) {
      selectedUserStatus =
          statusUserOptions.isNotEmpty ? statusUserOptions.first : "";
    }
  }

  Future<void> pickImage() async {
    final pickedFile = await ImagePicker()
        .pickImage(source: ImageSource.gallery, imageQuality: 70);
    if (pickedFile != null) {
      selectedImage = File(pickedFile.path);
      notifyListeners();
    }
  }

  Future<void> pickBannerImage() async {
    final pickedFile = await ImagePicker()
        .pickImage(source: ImageSource.gallery, imageQuality: 70);
    if (pickedFile != null) {
      selectedBannerImage = File(pickedFile.path);
      notifyListeners();
    }
  }

  void removeImage() {
    selectedImage = null;
    notifyListeners();
  }

  void removeBannerImage() {
    selectedBannerImage = null;
    notifyListeners();
  }

  void onStatusUserChanged(String? value) {
    if (value == null || value == selectedUserStatus) return;
    selectedUserStatus = value;
    notifyListeners();
  }

  void onStatusOriginalChanged(String? value) {
    if (value == selectedOriginalStatus) return;
    selectedOriginalStatus = value;
    notifyListeners();
  }

  void onProgressTypeChanged(String? value) {
    if (value == null || value == progressType) return;
    progressType = value;
    notifyListeners();
  }

  void onReleaseDayChanged(String? value) {
    if (value == selectedReleaseDay) return;
    selectedReleaseDay = value;
    notifyListeners();
  }

  void onRatingUpdate(double newRating) {
    if (newRating == selectedRating) return;
    selectedRating = newRating;
    notifyListeners();
  }

  void onGenresConfirm(List<int> values) {
    selectedGenres = values;
    notifyListeners();
  }

  Future<SaveResult> saveOrUpdateItem() async {
    if (isSaving || !formKey.currentState!.validate()) return SaveResult.error;

    _isSaving = true;
    notifyListeners();

    try {
      final isDuplicate = await _itemProvider.repository.isDuplicateTitleType(
        titleController.text.trim(),
        selectedType!,
        excludeItemId: initialItem?.id,
      );
      if (isDuplicate) return SaveResult.duplicate;

      File? imageToProcess =
          selectedImage?.path != initialItem?.image ? selectedImage : null;
      File? bannerImageToProcess =
          selectedBannerImage?.path != initialItem?.bannerImage
              ? selectedBannerImage
              : null;

      if (isEditMode) {
        final updatedItem = _createModelFromState(baseItem: initialItem);
        await _itemProvider.updateItem(updatedItem,
            imageFile: imageToProcess, bannerImageFile: bannerImageToProcess);
        await _itemGenreProvider.updateItemGenres(
            initialItem!.id!, selectedGenres);
      } else {
        final newItem = _createModelFromState();
        final newItemId = await _itemProvider.addItem(newItem,
            imageFile: imageToProcess, bannerImageFile: bannerImageToProcess);
        await _itemGenreProvider.saveItemGenres(newItemId, selectedGenres);
      }
      return SaveResult.success;
    } catch (e, s) {
      debugPrint('Error saving item: $e\n$s');
      return SaveResult.error;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }

  ItemModel _createModelFromState({ItemModel? baseItem}) {
    return ItemModel(
      id: baseItem?.id,
      createdAt: baseItem?.createdAt,
      isPinned: baseItem?.isPinned ?? false,
      title: titleController.text.trim(),
      typeId: selectedType!,
      description: descriptionController.text.trim().isEmpty
          ? null
          : descriptionController.text.trim(),
      statusUser: selectedUserStatus,
      statusOriginal: selectedOriginalStatus,
      progressType: progressType,
      lastProgress: progressNumberController.text.isNotEmpty
          ? int.parse(progressNumberController.text)
          : 0,
      rating: selectedRating,
      note: noteController.text.trim().isEmpty
          ? null
          : noteController.text.trim(),
      image: selectedImage?.path,
      bannerImage: selectedBannerImage?.path,
      releasedDay: selectedReleaseDay,
      sourceId: _fetchedSourceId,
      source: _fetchedSource,
      isSynced: _didFetchData || (baseItem?.isSynced ?? false),
      updatedAt: isEditMode ? DateTime.now() : null,
    );
  }

  // Cleanup
  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    progressNumberController.dispose();
    noteController.dispose();
    super.dispose();
  }
}