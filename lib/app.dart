import 'package:flutter/material.dart';
import 'core/theme/theme.dart';
import 'router/app_router.dart';

class MusifyApp extends StatelessWidget {
  const MusifyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Musify UI',
      theme: buildTheme(),
      home: const RootScaffold(),
    );
  }
}
