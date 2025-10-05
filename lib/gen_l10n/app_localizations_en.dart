// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSectionDisplay => 'Display';

  @override
  String get settingsDarkMode => 'Dark Mode';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsComingSoon => 'Coming Soon';

  @override
  String get settingsDeleteAllData => 'Delete All Data';

  @override
  String get settingsDeleteAllDataSubtitle => 'Permanently delete all item data';

  @override
  String get settingsSectionSecurity => 'Security';

  @override
  String get settingsAppLock => 'App Lock';

  @override
  String get settingsAppLockSubtitle => 'Add extra security to the app';

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get settingsPrivacySubtitle => 'Manage sensitive 18+ content';

  @override
  String get settingsSectionAbout => 'About App';

  @override
  String get settingsVersion => 'Version';

  @override
  String get settingsSelectLanguage => 'Select Language';

  @override
  String get settingsSectionData => 'Backup & Data';

  @override
  String get settingsBackupData => 'Backup Data';

  @override
  String get settingsBackupDataSubtitle => 'Save all your data to a file for later restoration';

  @override
  String get settingsRestoreData => 'Restore Data';

  @override
  String get settingsRestoreDataSubtitle => 'Load data from a backup file';

  @override
  String get settingsExportData => 'Export Report';

  @override
  String get settingsExportDataSubtitle => 'Create a PDF document of your data';

  @override
  String get restoreDialogTitle => 'Select Restore Method';

  @override
  String get restoreOptionWipeTitle => 'Replace All';

  @override
  String get restoreOptionWipeSubtitle => 'Delete all current data and replace it with data from the file.';

  @override
  String get restoreOptionMergeOverwriteTitle => 'Merge & Overwrite';

  @override
  String get restoreOptionMergeOverwriteSubtitle => 'Add new data and update existing data from the file.';

  @override
  String get restoreOptionMergeSkipTitle => 'Merge & Skip';

  @override
  String get restoreOptionMergeSkipSubtitle => 'Only add new data, keep existing data unchanged.';

  @override
  String get snackbarBackupSuccess => 'Data backed up successfully!';

  @override
  String get snackbarBackupFailed => 'Failed to back up data.';

  @override
  String get snackbarRestoreSuccess => 'Data restored successfully!';

  @override
  String get snackbarRestoreFailed => 'Failed to restore data or file is invalid.';

  @override
  String get snackbarExportPdfSuccess => 'PDF exported successfully!';

  @override
  String get snackbarExportPdfFailed => 'Failed to export PDF.';

  @override
  String get snackbarDeleteSuccess => 'All item data has been deleted.';

  @override
  String get snackbarAppLockDeactivated => 'App Lock Deactivated';

  @override
  String snackbarCountDeleteSuccess(Object count) {
    return 'All item data has been deleted.';
  }

  @override
  String get snackbarSingleDeleteSuccess => 'Item has been deleted.';

  @override
  String get confirmBackupMessage => 'This will create a JSON backup file of all your data. Continue?';

  @override
  String get confirmExportMessage => 'This will create a PDF report of all your data and may take some time. Continue?';

  @override
  String get statsTitle => 'Statistics';

  @override
  String get statsNoData => 'No data available yet';

  @override
  String get addItemHint => 'Add an item to see statistics';

  @override
  String get statsSummaryTotal => 'Total';

  @override
  String get statsChartDistributionByType => 'Distribution by Type';

  @override
  String get statsChartDistributionByStatus => 'Status Distribution';

  @override
  String get statsChartRecentItems => 'Recent Items';

  @override
  String statsItemCardTypePrefix(Object typeName) {
    return 'Type: $typeName';
  }

  @override
  String get homePage => 'Home';

  @override
  String homeAppBarItemsSelected(Object count) {
    return '$count items selected';
  }

  @override
  String get homeSearchHint => 'Search by title...';

  @override
  String homeDialogEditProgressTitle(Object title) {
    return 'Edit Progress: $title';
  }

  @override
  String get homeDialogEditProgressLabel => 'Last Progress';

  @override
  String get homeDialogEditProgressHint => 'Example: 120';

  @override
  String get homeFilterTitle => 'Filters';

  @override
  String get homeFilterApply => 'Apply Filters';

  @override
  String get homeFilterSort => 'Sort';

  @override
  String get homeFilterReset => 'Reset Filters';

  @override
  String get homeEmptyListTitle => 'No items yet';

  @override
  String get homeEmptyListSubtitle => 'Add an item by pressing the + button';

  @override
  String homeItemCardLastProgress(Object progressType, Object progressValue) {
    return 'Last $progressType: $progressValue';
  }

  @override
  String get homeItemCardRatingSuffix => '/10';

  @override
  String get formUpdateItemTitle => 'Edit Item';

  @override
  String get formAddItemTitle => 'Add Item';

  @override
  String get formUpdating => 'Updating...';

  @override
  String get formSaving => 'Saving...';

  @override
  String get formSuccessUpdate => 'Data updated successfully';

  @override
  String get formSuccessSave => 'Data saved successfully';

  @override
  String get formErrorUpdate => 'Failed to update. Please check all required fields.';

  @override
  String get formErrorSave => 'Failed to save. Please check all required fields.';

  @override
  String get formSectionBasic => 'Basic Info';

  @override
  String get formSectionDetails => 'Details';

  @override
  String get formSectionProgressRating => 'Progress & Rating';

  @override
  String get formSectionAdditional => 'Additional Info';

  @override
  String get formFieldSelectGenreTitle => 'Select Genre';

  @override
  String get formValidatorMinOneGenre => 'Must select at least one genre';

  @override
  String get formFieldReleaseDay => 'Release Day';

  @override
  String get formFieldProgress => 'Progress';

  @override
  String get formFieldCount => 'Count';

  @override
  String get formSectionImages => 'Images';

  @override
  String get formFieldCoverImage => 'Cover Image';

  @override
  String get formFieldCoverImageHint => 'Select Cover Image';

  @override
  String get formFieldBannerImage => 'Banner Image';

  @override
  String get formFieldBannerImageHint => 'Select Banner Image';

  @override
  String get formRatingSuffix => ' / 10';

  @override
  String formFieldRequired(Object field) {
    return '$field is required';
  }

  @override
  String get formFieldSelectType => 'Please select type';

  @override
  String get replaceDataTitle => 'Replace data?';

  @override
  String get replaceDataContent => 'Do you want to replace existing fields with data from the internet?';

  @override
  String get duplicateItemError => 'An item with the same title and type already exists!';

  @override
  String get progressUpdated => 'Progress updated successfully';

  @override
  String get progressFailed => 'Failed to update progress';

  @override
  String detailRatingLabel(Object ratingValue) {
    return 'Rating: $ratingValue/10';
  }

  @override
  String get detailSectionInfo => 'Information';

  @override
  String get detailCreatedOn => 'Created on';

  @override
  String get detailUpdatedOn => 'Updated on';

  @override
  String get globalSearch => 'Search';

  @override
  String get detailSource => 'Source';

  @override
  String get pinLockTitle => 'Enter Your PIN';

  @override
  String get pinLockIncorrect => 'Incorrect PIN.';

  @override
  String get pinSetupCreate => 'Create New PIN';

  @override
  String get pinSetupConfirm => 'Confirm PIN';

  @override
  String get pinSetupSuccess => 'App Lock Enabled';

  @override
  String get pinSetupMismatch => 'PIN does not match.';

  @override
  String get confirmDeleteTitle => 'Confirm Delete Data';

  @override
  String get confirmDeleteMessage => 'Are you sure you want to delete all item data?';

  @override
  String get confirmDeleteWrongPin => 'Incorrect PIN.';

  @override
  String get pinSetupTitle => 'Create PIN';

  @override
  String get pinSetupConfirmTitle => 'Confirm PIN';

  @override
  String get pinSetupConfirmHint => 'Confirm PIN';

  @override
  String get pinInputTitle => 'Enter PIN';

  @override
  String get pinInputConfirm => 'Proceed';

  @override
  String get pinInputWrong => 'Incorrect PIN.';

  @override
  String get privacyAdultContentTitle => 'Adult Content';

  @override
  String get privacyAdultContentSubtitle => 'Protect from adult content';

  @override
  String get privacyAdultContentSwitch => 'Hide Adult Content';

  @override
  String confirmDeleteSelectedItems(Object count) {
    return 'Are you sure you want to delete $count selected item(s)?';
  }

  @override
  String confirmDeleteSingleItem(Object item) {
    return 'Are you sure you want to delete \"$item\"?';
  }

  @override
  String get formAnilistNotFound => 'Could not find any matching results';

  @override
  String get globalMonthJan => 'Jan';

  @override
  String get globalMonthFeb => 'Feb';

  @override
  String get globalMonthMar => 'Mar';

  @override
  String get globalMonthApr => 'Apr';

  @override
  String get globalMonthMay => 'May';

  @override
  String get globalMonthJun => 'Jun';

  @override
  String get globalMonthJul => 'Jul';

  @override
  String get globalMonthAug => 'Aug';

  @override
  String get globalMonthSep => 'Sep';

  @override
  String get globalMonthOct => 'Oct';

  @override
  String get globalMonthNov => 'Nov';

  @override
  String get globalMonthDec => 'Dec';

  @override
  String get globalDayMonday => 'Monday';

  @override
  String get globalDayTuesday => 'Tuesday';

  @override
  String get globalDayWednesday => 'Wednesday';

  @override
  String get globalDayThursday => 'Thursday';

  @override
  String get globalDayFriday => 'Friday';

  @override
  String get globalDaySaturday => 'Saturday';

  @override
  String get globalDaySunday => 'Sunday';

  @override
  String get globalProgressTypeChapter => 'Chapter';

  @override
  String get globalProgressTypeEpisode => 'Episode';

  @override
  String get globalCancel => 'Cancel';

  @override
  String get globalContinue => 'Continue';

  @override
  String get globalSave => 'Save';

  @override
  String get globalEdit => 'Edit';

  @override
  String get globalStatus => 'Status';

  @override
  String get globalType => 'Type';

  @override
  String get globalGenre => 'Genre';

  @override
  String get globalTitle => 'Title';

  @override
  String get globalDescription => 'Description';

  @override
  String get globalNotes => 'Notes';

  @override
  String get globalRating => 'Rating';

  @override
  String get globalDelete => 'Delete';

  @override
  String get globalClose => 'Close';

  @override
  String get globalPin => 'PIN';

  @override
  String get globalPinned => 'Pin';

  @override
  String get globalUnpin => 'Unpin';

  @override
  String get globalNone => 'None';

  @override
  String get homeFilterSortUpdatedLatest => 'Latest Updated';

  @override
  String get homeFilterSortUpdatedOldest => 'Oldest Updated';

  @override
  String get homeFilterSortTitleAtoZ => 'Title (A-Z)';

  @override
  String get homeFilterSortTitleZtoA => 'Title (Z-A)';

  @override
  String get homeFilterSortRatingHighest => 'Rating (Highest)';

  @override
  String get homeFilterSortRatingLowest => 'Rating (Lowest)';

  @override
  String get homeFilterSortProgressMost => 'Progress (Most)';

  @override
  String get homeFilterSortProgressLeast => 'Progress (Least)';

  @override
  String get homeFilterSortReleaseDateNewest => 'Release Date (Newest)';

  @override
  String get homeFilterSortReleaseDateOldest => 'Release Date (Oldest)';

  @override
  String get statusOriginalOngoing => 'Ongoing';

  @override
  String get statusOriginalFinished => 'Finished';

  @override
  String get statusOriginalUpcoming => 'Upcoming';

  @override
  String get statusUserPlanToWatch => 'Plan to Watch';

  @override
  String get statusUserWatching => 'Watching';

  @override
  String get statusUserPlanToRead => 'Plan to Read';

  @override
  String get statusUserReading => 'Reading';

  @override
  String get statusUserOnHold => 'On Hold';

  @override
  String get statusUserDropped => 'Dropped';

  @override
  String get statusUserPlan => 'Watching / Reading ';

  @override
  String get statusUserCompleted => 'Completed';

  @override
  String get statusOriginal => 'Original Status';

  @override
  String get statusUser => 'My Status';
}
