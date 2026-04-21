import 'package:flutter/material.dart';
import 'package:endpointsaas/app/router/router.dart';

Future<void> showErrorDialog(String title, String message) async {
  final navigator = AppRouter.navigatorKey;
  final context = navigator.currentState?.overlay?.context;
  if (context == null) return;

  await showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}
