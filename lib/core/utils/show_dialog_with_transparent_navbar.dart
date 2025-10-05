import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:listly/core/config/app_styles.dart';

Future<T?> showDialogWithTransparentNavBar<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
}) async {

  
  SystemChrome.setSystemUIOverlayStyle(transparentSystemUiStyle);

  final result = await showDialog<T>(
    context: context,
    barrierColor: Colors.black54,
    barrierDismissible: barrierDismissible,
    builder: builder,
  );

  if (context.mounted) {
    SystemChrome.setSystemUIOverlayStyle(defaultSystemUiStyle);
  }

  return result;
}
