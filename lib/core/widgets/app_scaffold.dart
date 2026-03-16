import 'package:flutter/material.dart';

class AppScaffold extends StatelessWidget {
  final String? title;
  final Widget body;
  final bool showAppBar;
  final Color? backgroundColor;
  final Widget? floatingActionButton;

  const AppScaffold({
    super.key,
    this.title,
    required this.body,
    this.showAppBar = true,
    this.backgroundColor,
    this.floatingActionButton,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
      appBar: showAppBar && title != null
          ? AppBar(
              title: Text(title!),
              centerTitle: true,
            )
          : null,
      body: body,
      floatingActionButton: floatingActionButton,
    );
  }
}
