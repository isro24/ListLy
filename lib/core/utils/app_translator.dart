import 'package:flutter/material.dart';
import 'package:listly/gen_l10n/app_localizations.dart';

class AppTranslator {
  AppTranslator._();

  static final Map<String, String Function(AppLocalizations)> _originalStatusMap = {
    "Ongoing": (l10n) => l10n.statusOriginalOngoing,
    "Finished": (l10n) => l10n.statusOriginalFinished,
    "Upcoming": (l10n) => l10n.statusOriginalUpcoming,
  };

  static final Map<String, String Function(AppLocalizations)> _userStatusMap = {
    "Plan to Watch": (l10n) => l10n.statusUserPlanToWatch,
    "Watching": (l10n) => l10n.statusUserWatching,
    "Plan to Read": (l10n) => l10n.statusUserPlanToRead,
    "Reading": (l10n) => l10n.statusUserReading,
    "On Hold": (l10n) => l10n.statusUserOnHold,
    "Dropped": (l10n) => l10n.statusUserDropped,
    "Completed": (l10n) => l10n.statusUserCompleted,
  };

  static final Map<String, String Function(AppLocalizations)> _dayMap = {
    "Monday": (l10n) => l10n.globalDayMonday,
    "Tuesday": (l10n) => l10n.globalDayTuesday,
    "Wednesday": (l10n) => l10n.globalDayWednesday,
    "Thursday": (l10n) => l10n.globalDayThursday,
    "Friday": (l10n) => l10n.globalDayFriday,
    "Saturday": (l10n) => l10n.globalDaySaturday,
    "Sunday": (l10n) => l10n.globalDaySunday,
  };

  static final Map<String, String Function(AppLocalizations)> _progressTypeMap = {
    "Chapter": (l10n) => l10n.globalProgressTypeChapter,
    "Episode": (l10n) => l10n.globalProgressTypeEpisode,
  };

  static final Map<String, String Function(AppLocalizations)> _allTranslations = {
    ..._originalStatusMap,
    ..._userStatusMap,
    ..._dayMap,
    ..._progressTypeMap,
  };

  static String translate(BuildContext context, String key) {
    final l10n = AppLocalizations.of(context)!;
    
    if (_allTranslations.containsKey(key)) {
      return _allTranslations[key]!(l10n);
    }
    
    return key;
  }
}