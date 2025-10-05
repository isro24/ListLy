import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen_l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id')
  ];

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsSectionDisplay.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get settingsSectionDisplay;

  /// No description provided for @settingsDarkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get settingsDarkMode;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming Soon'**
  String get settingsComingSoon;

  /// No description provided for @settingsDeleteAllData.
  ///
  /// In en, this message translates to:
  /// **'Delete All Data'**
  String get settingsDeleteAllData;

  /// No description provided for @settingsDeleteAllDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete all item data'**
  String get settingsDeleteAllDataSubtitle;

  /// No description provided for @settingsSectionSecurity.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get settingsSectionSecurity;

  /// No description provided for @settingsAppLock.
  ///
  /// In en, this message translates to:
  /// **'App Lock'**
  String get settingsAppLock;

  /// No description provided for @settingsAppLockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add extra security to the app'**
  String get settingsAppLockSubtitle;

  /// No description provided for @settingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settingsPrivacy;

  /// No description provided for @settingsPrivacySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage sensitive 18+ content'**
  String get settingsPrivacySubtitle;

  /// No description provided for @settingsSectionAbout.
  ///
  /// In en, this message translates to:
  /// **'About App'**
  String get settingsSectionAbout;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get settingsVersion;

  /// No description provided for @settingsSelectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get settingsSelectLanguage;

  /// No description provided for @settingsSectionData.
  ///
  /// In en, this message translates to:
  /// **'Backup & Data'**
  String get settingsSectionData;

  /// No description provided for @settingsBackupData.
  ///
  /// In en, this message translates to:
  /// **'Backup Data'**
  String get settingsBackupData;

  /// No description provided for @settingsBackupDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save all your data to a file for later restoration'**
  String get settingsBackupDataSubtitle;

  /// No description provided for @settingsRestoreData.
  ///
  /// In en, this message translates to:
  /// **'Restore Data'**
  String get settingsRestoreData;

  /// No description provided for @settingsRestoreDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Load data from a backup file'**
  String get settingsRestoreDataSubtitle;

  /// No description provided for @settingsExportData.
  ///
  /// In en, this message translates to:
  /// **'Export Report'**
  String get settingsExportData;

  /// No description provided for @settingsExportDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create a PDF document of your data'**
  String get settingsExportDataSubtitle;

  /// No description provided for @restoreDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Restore Method'**
  String get restoreDialogTitle;

  /// No description provided for @restoreOptionWipeTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace All'**
  String get restoreOptionWipeTitle;

  /// No description provided for @restoreOptionWipeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all current data and replace it with data from the file.'**
  String get restoreOptionWipeSubtitle;

  /// No description provided for @restoreOptionMergeOverwriteTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge & Overwrite'**
  String get restoreOptionMergeOverwriteTitle;

  /// No description provided for @restoreOptionMergeOverwriteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add new data and update existing data from the file.'**
  String get restoreOptionMergeOverwriteSubtitle;

  /// No description provided for @restoreOptionMergeSkipTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge & Skip'**
  String get restoreOptionMergeSkipTitle;

  /// No description provided for @restoreOptionMergeSkipSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Only add new data, keep existing data unchanged.'**
  String get restoreOptionMergeSkipSubtitle;

  /// No description provided for @snackbarBackupSuccess.
  ///
  /// In en, this message translates to:
  /// **'Data backed up successfully!'**
  String get snackbarBackupSuccess;

  /// No description provided for @snackbarBackupFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to back up data.'**
  String get snackbarBackupFailed;

  /// No description provided for @snackbarRestoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Data restored successfully!'**
  String get snackbarRestoreSuccess;

  /// No description provided for @snackbarRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to restore data or file is invalid.'**
  String get snackbarRestoreFailed;

  /// No description provided for @snackbarExportPdfSuccess.
  ///
  /// In en, this message translates to:
  /// **'PDF exported successfully!'**
  String get snackbarExportPdfSuccess;

  /// No description provided for @snackbarExportPdfFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to export PDF.'**
  String get snackbarExportPdfFailed;

  /// No description provided for @snackbarDeleteSuccess.
  ///
  /// In en, this message translates to:
  /// **'All item data has been deleted.'**
  String get snackbarDeleteSuccess;

  /// No description provided for @snackbarAppLockDeactivated.
  ///
  /// In en, this message translates to:
  /// **'App Lock Deactivated'**
  String get snackbarAppLockDeactivated;

  /// No description provided for @snackbarCountDeleteSuccess.
  ///
  /// In en, this message translates to:
  /// **'All item data has been deleted.'**
  String snackbarCountDeleteSuccess(Object count);

  /// No description provided for @snackbarSingleDeleteSuccess.
  ///
  /// In en, this message translates to:
  /// **'Item has been deleted.'**
  String get snackbarSingleDeleteSuccess;

  /// No description provided for @confirmBackupMessage.
  ///
  /// In en, this message translates to:
  /// **'This will create a JSON backup file of all your data. Continue?'**
  String get confirmBackupMessage;

  /// No description provided for @confirmExportMessage.
  ///
  /// In en, this message translates to:
  /// **'This will create a PDF report of all your data and may take some time. Continue?'**
  String get confirmExportMessage;

  /// No description provided for @statsTitle.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statsTitle;

  /// No description provided for @statsNoData.
  ///
  /// In en, this message translates to:
  /// **'No data available yet'**
  String get statsNoData;

  /// No description provided for @addItemHint.
  ///
  /// In en, this message translates to:
  /// **'Add an item to see statistics'**
  String get addItemHint;

  /// No description provided for @statsSummaryTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get statsSummaryTotal;

  /// No description provided for @statsChartDistributionByType.
  ///
  /// In en, this message translates to:
  /// **'Distribution by Type'**
  String get statsChartDistributionByType;

  /// No description provided for @statsChartDistributionByStatus.
  ///
  /// In en, this message translates to:
  /// **'Status Distribution'**
  String get statsChartDistributionByStatus;

  /// No description provided for @statsChartRecentItems.
  ///
  /// In en, this message translates to:
  /// **'Recent Items'**
  String get statsChartRecentItems;

  /// No description provided for @statsItemCardTypePrefix.
  ///
  /// In en, this message translates to:
  /// **'Type: {typeName}'**
  String statsItemCardTypePrefix(Object typeName);

  /// No description provided for @homePage.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homePage;

  /// No description provided for @homeAppBarItemsSelected.
  ///
  /// In en, this message translates to:
  /// **'{count} items selected'**
  String homeAppBarItemsSelected(Object count);

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by title...'**
  String get homeSearchHint;

  /// No description provided for @homeDialogEditProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Progress: {title}'**
  String homeDialogEditProgressTitle(Object title);

  /// No description provided for @homeDialogEditProgressLabel.
  ///
  /// In en, this message translates to:
  /// **'Last Progress'**
  String get homeDialogEditProgressLabel;

  /// No description provided for @homeDialogEditProgressHint.
  ///
  /// In en, this message translates to:
  /// **'Example: 120'**
  String get homeDialogEditProgressHint;

  /// No description provided for @homeFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get homeFilterTitle;

  /// No description provided for @homeFilterApply.
  ///
  /// In en, this message translates to:
  /// **'Apply Filters'**
  String get homeFilterApply;

  /// No description provided for @homeFilterSort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get homeFilterSort;

  /// No description provided for @homeFilterReset.
  ///
  /// In en, this message translates to:
  /// **'Reset Filters'**
  String get homeFilterReset;

  /// No description provided for @homeEmptyListTitle.
  ///
  /// In en, this message translates to:
  /// **'No items yet'**
  String get homeEmptyListTitle;

  /// No description provided for @homeEmptyListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add an item by pressing the + button'**
  String get homeEmptyListSubtitle;

  /// No description provided for @homeItemCardLastProgress.
  ///
  /// In en, this message translates to:
  /// **'Last {progressType}: {progressValue}'**
  String homeItemCardLastProgress(Object progressType, Object progressValue);

  /// No description provided for @homeItemCardRatingSuffix.
  ///
  /// In en, this message translates to:
  /// **'/10'**
  String get homeItemCardRatingSuffix;

  /// No description provided for @formUpdateItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Item'**
  String get formUpdateItemTitle;

  /// No description provided for @formAddItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Item'**
  String get formAddItemTitle;

  /// No description provided for @formUpdating.
  ///
  /// In en, this message translates to:
  /// **'Updating...'**
  String get formUpdating;

  /// No description provided for @formSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get formSaving;

  /// No description provided for @formSuccessUpdate.
  ///
  /// In en, this message translates to:
  /// **'Data updated successfully'**
  String get formSuccessUpdate;

  /// No description provided for @formSuccessSave.
  ///
  /// In en, this message translates to:
  /// **'Data saved successfully'**
  String get formSuccessSave;

  /// No description provided for @formErrorUpdate.
  ///
  /// In en, this message translates to:
  /// **'Failed to update. Please check all required fields.'**
  String get formErrorUpdate;

  /// No description provided for @formErrorSave.
  ///
  /// In en, this message translates to:
  /// **'Failed to save. Please check all required fields.'**
  String get formErrorSave;

  /// No description provided for @formSectionBasic.
  ///
  /// In en, this message translates to:
  /// **'Basic Info'**
  String get formSectionBasic;

  /// No description provided for @formSectionDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get formSectionDetails;

  /// No description provided for @formSectionProgressRating.
  ///
  /// In en, this message translates to:
  /// **'Progress & Rating'**
  String get formSectionProgressRating;

  /// No description provided for @formSectionAdditional.
  ///
  /// In en, this message translates to:
  /// **'Additional Info'**
  String get formSectionAdditional;

  /// No description provided for @formFieldSelectGenreTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Genre'**
  String get formFieldSelectGenreTitle;

  /// No description provided for @formValidatorMinOneGenre.
  ///
  /// In en, this message translates to:
  /// **'Must select at least one genre'**
  String get formValidatorMinOneGenre;

  /// No description provided for @formFieldReleaseDay.
  ///
  /// In en, this message translates to:
  /// **'Release Day'**
  String get formFieldReleaseDay;

  /// No description provided for @formFieldProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get formFieldProgress;

  /// No description provided for @formFieldCount.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get formFieldCount;

  /// No description provided for @formSectionImages.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get formSectionImages;

  /// No description provided for @formFieldCoverImage.
  ///
  /// In en, this message translates to:
  /// **'Cover Image'**
  String get formFieldCoverImage;

  /// No description provided for @formFieldCoverImageHint.
  ///
  /// In en, this message translates to:
  /// **'Select Cover Image'**
  String get formFieldCoverImageHint;

  /// No description provided for @formFieldBannerImage.
  ///
  /// In en, this message translates to:
  /// **'Banner Image'**
  String get formFieldBannerImage;

  /// No description provided for @formFieldBannerImageHint.
  ///
  /// In en, this message translates to:
  /// **'Select Banner Image'**
  String get formFieldBannerImageHint;

  /// No description provided for @formRatingSuffix.
  ///
  /// In en, this message translates to:
  /// **' / 10'**
  String get formRatingSuffix;

  /// No description provided for @formFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'{field} is required'**
  String formFieldRequired(Object field);

  /// No description provided for @formFieldSelectType.
  ///
  /// In en, this message translates to:
  /// **'Please select type'**
  String get formFieldSelectType;

  /// No description provided for @replaceDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace data?'**
  String get replaceDataTitle;

  /// No description provided for @replaceDataContent.
  ///
  /// In en, this message translates to:
  /// **'Do you want to replace existing fields with data from the internet?'**
  String get replaceDataContent;

  /// No description provided for @duplicateItemError.
  ///
  /// In en, this message translates to:
  /// **'An item with the same title and type already exists!'**
  String get duplicateItemError;

  /// No description provided for @progressUpdated.
  ///
  /// In en, this message translates to:
  /// **'Progress updated successfully'**
  String get progressUpdated;

  /// No description provided for @progressFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update progress'**
  String get progressFailed;

  /// No description provided for @detailRatingLabel.
  ///
  /// In en, this message translates to:
  /// **'Rating: {ratingValue}/10'**
  String detailRatingLabel(Object ratingValue);

  /// No description provided for @detailSectionInfo.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get detailSectionInfo;

  /// No description provided for @detailCreatedOn.
  ///
  /// In en, this message translates to:
  /// **'Created on'**
  String get detailCreatedOn;

  /// No description provided for @detailUpdatedOn.
  ///
  /// In en, this message translates to:
  /// **'Updated on'**
  String get detailUpdatedOn;

  /// No description provided for @globalSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get globalSearch;

  /// No description provided for @detailSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get detailSource;

  /// No description provided for @pinLockTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter Your PIN'**
  String get pinLockTitle;

  /// No description provided for @pinLockIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Incorrect PIN.'**
  String get pinLockIncorrect;

  /// No description provided for @pinSetupCreate.
  ///
  /// In en, this message translates to:
  /// **'Create New PIN'**
  String get pinSetupCreate;

  /// No description provided for @pinSetupConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm PIN'**
  String get pinSetupConfirm;

  /// No description provided for @pinSetupSuccess.
  ///
  /// In en, this message translates to:
  /// **'App Lock Enabled'**
  String get pinSetupSuccess;

  /// No description provided for @pinSetupMismatch.
  ///
  /// In en, this message translates to:
  /// **'PIN does not match.'**
  String get pinSetupMismatch;

  /// No description provided for @confirmDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete Data'**
  String get confirmDeleteTitle;

  /// No description provided for @confirmDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete all item data?'**
  String get confirmDeleteMessage;

  /// No description provided for @confirmDeleteWrongPin.
  ///
  /// In en, this message translates to:
  /// **'Incorrect PIN.'**
  String get confirmDeleteWrongPin;

  /// No description provided for @pinSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Create PIN'**
  String get pinSetupTitle;

  /// No description provided for @pinSetupConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm PIN'**
  String get pinSetupConfirmTitle;

  /// No description provided for @pinSetupConfirmHint.
  ///
  /// In en, this message translates to:
  /// **'Confirm PIN'**
  String get pinSetupConfirmHint;

  /// No description provided for @pinInputTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN'**
  String get pinInputTitle;

  /// No description provided for @pinInputConfirm.
  ///
  /// In en, this message translates to:
  /// **'Proceed'**
  String get pinInputConfirm;

  /// No description provided for @pinInputWrong.
  ///
  /// In en, this message translates to:
  /// **'Incorrect PIN.'**
  String get pinInputWrong;

  /// No description provided for @privacyAdultContentTitle.
  ///
  /// In en, this message translates to:
  /// **'Adult Content'**
  String get privacyAdultContentTitle;

  /// No description provided for @privacyAdultContentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Protect from adult content'**
  String get privacyAdultContentSubtitle;

  /// No description provided for @privacyAdultContentSwitch.
  ///
  /// In en, this message translates to:
  /// **'Hide Adult Content'**
  String get privacyAdultContentSwitch;

  /// No description provided for @confirmDeleteSelectedItems.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {count} selected item(s)?'**
  String confirmDeleteSelectedItems(Object count);

  /// No description provided for @confirmDeleteSingleItem.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{item}\"?'**
  String confirmDeleteSingleItem(Object item);

  /// No description provided for @formAnilistNotFound.
  ///
  /// In en, this message translates to:
  /// **'Could not find any matching results'**
  String get formAnilistNotFound;

  /// No description provided for @globalMonthJan.
  ///
  /// In en, this message translates to:
  /// **'Jan'**
  String get globalMonthJan;

  /// No description provided for @globalMonthFeb.
  ///
  /// In en, this message translates to:
  /// **'Feb'**
  String get globalMonthFeb;

  /// No description provided for @globalMonthMar.
  ///
  /// In en, this message translates to:
  /// **'Mar'**
  String get globalMonthMar;

  /// No description provided for @globalMonthApr.
  ///
  /// In en, this message translates to:
  /// **'Apr'**
  String get globalMonthApr;

  /// No description provided for @globalMonthMay.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get globalMonthMay;

  /// No description provided for @globalMonthJun.
  ///
  /// In en, this message translates to:
  /// **'Jun'**
  String get globalMonthJun;

  /// No description provided for @globalMonthJul.
  ///
  /// In en, this message translates to:
  /// **'Jul'**
  String get globalMonthJul;

  /// No description provided for @globalMonthAug.
  ///
  /// In en, this message translates to:
  /// **'Aug'**
  String get globalMonthAug;

  /// No description provided for @globalMonthSep.
  ///
  /// In en, this message translates to:
  /// **'Sep'**
  String get globalMonthSep;

  /// No description provided for @globalMonthOct.
  ///
  /// In en, this message translates to:
  /// **'Oct'**
  String get globalMonthOct;

  /// No description provided for @globalMonthNov.
  ///
  /// In en, this message translates to:
  /// **'Nov'**
  String get globalMonthNov;

  /// No description provided for @globalMonthDec.
  ///
  /// In en, this message translates to:
  /// **'Dec'**
  String get globalMonthDec;

  /// No description provided for @globalDayMonday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get globalDayMonday;

  /// No description provided for @globalDayTuesday.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get globalDayTuesday;

  /// No description provided for @globalDayWednesday.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get globalDayWednesday;

  /// No description provided for @globalDayThursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get globalDayThursday;

  /// No description provided for @globalDayFriday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get globalDayFriday;

  /// No description provided for @globalDaySaturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get globalDaySaturday;

  /// No description provided for @globalDaySunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get globalDaySunday;

  /// No description provided for @globalProgressTypeChapter.
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get globalProgressTypeChapter;

  /// No description provided for @globalProgressTypeEpisode.
  ///
  /// In en, this message translates to:
  /// **'Episode'**
  String get globalProgressTypeEpisode;

  /// No description provided for @globalCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get globalCancel;

  /// No description provided for @globalContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get globalContinue;

  /// No description provided for @globalSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get globalSave;

  /// No description provided for @globalEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get globalEdit;

  /// No description provided for @globalStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get globalStatus;

  /// No description provided for @globalType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get globalType;

  /// No description provided for @globalGenre.
  ///
  /// In en, this message translates to:
  /// **'Genre'**
  String get globalGenre;

  /// No description provided for @globalTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get globalTitle;

  /// No description provided for @globalDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get globalDescription;

  /// No description provided for @globalNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get globalNotes;

  /// No description provided for @globalRating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get globalRating;

  /// No description provided for @globalDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get globalDelete;

  /// No description provided for @globalClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get globalClose;

  /// No description provided for @globalPin.
  ///
  /// In en, this message translates to:
  /// **'PIN'**
  String get globalPin;

  /// No description provided for @globalPinned.
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get globalPinned;

  /// No description provided for @globalUnpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get globalUnpin;

  /// No description provided for @globalNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get globalNone;

  /// No description provided for @homeFilterSortUpdatedLatest.
  ///
  /// In en, this message translates to:
  /// **'Latest Updated'**
  String get homeFilterSortUpdatedLatest;

  /// No description provided for @homeFilterSortUpdatedOldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest Updated'**
  String get homeFilterSortUpdatedOldest;

  /// No description provided for @homeFilterSortTitleAtoZ.
  ///
  /// In en, this message translates to:
  /// **'Title (A-Z)'**
  String get homeFilterSortTitleAtoZ;

  /// No description provided for @homeFilterSortTitleZtoA.
  ///
  /// In en, this message translates to:
  /// **'Title (Z-A)'**
  String get homeFilterSortTitleZtoA;

  /// No description provided for @homeFilterSortRatingHighest.
  ///
  /// In en, this message translates to:
  /// **'Rating (Highest)'**
  String get homeFilterSortRatingHighest;

  /// No description provided for @homeFilterSortRatingLowest.
  ///
  /// In en, this message translates to:
  /// **'Rating (Lowest)'**
  String get homeFilterSortRatingLowest;

  /// No description provided for @homeFilterSortProgressMost.
  ///
  /// In en, this message translates to:
  /// **'Progress (Most)'**
  String get homeFilterSortProgressMost;

  /// No description provided for @homeFilterSortProgressLeast.
  ///
  /// In en, this message translates to:
  /// **'Progress (Least)'**
  String get homeFilterSortProgressLeast;

  /// No description provided for @homeFilterSortReleaseDateNewest.
  ///
  /// In en, this message translates to:
  /// **'Release Date (Newest)'**
  String get homeFilterSortReleaseDateNewest;

  /// No description provided for @homeFilterSortReleaseDateOldest.
  ///
  /// In en, this message translates to:
  /// **'Release Date (Oldest)'**
  String get homeFilterSortReleaseDateOldest;

  /// No description provided for @statusOriginalOngoing.
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get statusOriginalOngoing;

  /// No description provided for @statusOriginalFinished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get statusOriginalFinished;

  /// No description provided for @statusOriginalUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get statusOriginalUpcoming;

  /// No description provided for @statusUserPlanToWatch.
  ///
  /// In en, this message translates to:
  /// **'Plan to Watch'**
  String get statusUserPlanToWatch;

  /// No description provided for @statusUserWatching.
  ///
  /// In en, this message translates to:
  /// **'Watching'**
  String get statusUserWatching;

  /// No description provided for @statusUserPlanToRead.
  ///
  /// In en, this message translates to:
  /// **'Plan to Read'**
  String get statusUserPlanToRead;

  /// No description provided for @statusUserReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get statusUserReading;

  /// No description provided for @statusUserOnHold.
  ///
  /// In en, this message translates to:
  /// **'On Hold'**
  String get statusUserOnHold;

  /// No description provided for @statusUserDropped.
  ///
  /// In en, this message translates to:
  /// **'Dropped'**
  String get statusUserDropped;

  /// No description provided for @statusUserPlan.
  ///
  /// In en, this message translates to:
  /// **'Watching / Reading '**
  String get statusUserPlan;

  /// No description provided for @statusUserCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusUserCompleted;

  /// No description provided for @statusOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original Status'**
  String get statusOriginal;

  /// No description provided for @statusUser.
  ///
  /// In en, this message translates to:
  /// **'My Status'**
  String get statusUser;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'id': return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
