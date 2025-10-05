import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:listly/core/constants/colors.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:listly/gen_l10n/app_localizations.dart';
import 'dart:io';

Future<void> launchGoogleSearch(String query) async {
  final url = 'https://www.google.com/search?q=${Uri.encodeComponent(query)}';
  final uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

void showFullscreenImage(BuildContext context, String imagePath) {
  final TransformationController controller = TransformationController();

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.light,
    statusBarIconBrightness: Brightness.light,
  ));

  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close',
    transitionDuration: const Duration(milliseconds: 1000),
    pageBuilder: (context, animation, secondaryAnimation) {
      return GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: Container(
          color: Colors.black45,
          alignment: Alignment.center,
          child: InteractiveViewer(
            transformationController: controller,
            panEnabled: true,
            scaleEnabled: true,
            minScale: 1.0,
            maxScale: 5.0,
            boundaryMargin: const EdgeInsets.all(100),
            child: Image.file(
              File(imagePath),
              fit: BoxFit.contain,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
        ),
      );
    },
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      animation.addStatusListener((status) {
        if (status == AnimationStatus.dismissed) {
          SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            systemNavigationBarColor: Colors.transparent,
            systemNavigationBarIconBrightness: Brightness.dark,
            statusBarIconBrightness: Brightness.dark,
          ));
        }
      });
      return FadeTransition(opacity: animation, child: child);
    },
  );
}

Color getOriginalStatusColor(String status) {
  switch (status) {
    case "Ongoing": return AppColors.blue;
    case "Finished": return Colors.green;
    case "Upcoming": return Colors.orange;
    default: return Colors.grey;
  }
}

IconData getOriginalStatusIcon(String status) {
  switch (status) {
    case "Ongoing": return Icons.play_circle_outline;
    case "Finished": return Icons.check_circle_outline;
    case "Upcoming": return Icons.pause_circle_outline;
    default: return Icons.help_outline;
  }
}

Color getUserStatusColor(String statusUser) {
  switch (statusUser) {
    case "Plan to Watch":
    case "Plan to Read":
      return Colors.lightBlueAccent;
    case "Watching":
    case "Reading":
      return Colors.orange;
    case "Completed":
      return Colors.green;
    case "Dropped":
      return Colors.red;
    case "On Hold":
      return Colors.grey;
    default:
      return Colors.grey;
  }
}

IconData getUserStatusIcon(String statusUser) {
  switch (statusUser) {
    case "Plan to Watch":
    case "Plan to Read":
      return Icons.schedule;
    case "Watching":
    case "Reading":
      return Icons.play_arrow;
    case "Completed":
      return Icons.check_circle;
    case "Dropped":
      return Icons.cancel;
    case "On Hold":
      return Icons.pause_circle;
    default:
      return Icons.help_outline;
  }
}

String getTranslatedMonth(int month, AppLocalizations l10n) {
  switch (month) {
    case 1: return l10n.globalMonthJan;
    case 2: return l10n.globalMonthFeb;
    case 3: return l10n.globalMonthMar;
    case 4: return l10n.globalMonthApr;
    case 5: return l10n.globalMonthMay;
    case 6: return l10n.globalMonthJun;
    case 7: return l10n.globalMonthJul;
    case 8: return l10n.globalMonthAug;
    case 9: return l10n.globalMonthSep;
    case 10: return l10n.globalMonthOct;
    case 11: return l10n.globalMonthNov;
    case 12: return l10n.globalMonthDec;
    default: return '';
  }
}

String formatDateTime(DateTime dt, AppLocalizations l10n) {
  final monthName = getTranslatedMonth(dt.month, l10n);
  return "$monthName ${dt.day}, ${dt.year}, ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
}