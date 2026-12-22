import 'package:flutter/material.dart';

import 'app_background.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.body,
    this.title,
    this.floatingActionButton,
    this.safeArea = false,
  });

  final Widget body;
  final String? title;
  final Widget? floatingActionButton;
  final bool safeArea;

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: title == null ? null : AppBar(title: Text(title!)),
        floatingActionButton: floatingActionButton,
        body: safeArea ? SafeArea(child: body) : body,
      ),
    );
  }
}
