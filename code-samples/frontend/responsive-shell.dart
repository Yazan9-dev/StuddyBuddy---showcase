// Sanitized and shortened showcase excerpt.
// This file is illustrative and is not a standalone StudyBuddy screen.

import 'package:flutter/material.dart';

abstract final class AppBreakpoints {
  static const mobileMax = 699.0;
  static const tabletMax = 1099.0;

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width <= mobileMax;

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width > mobileMax && width <= tabletMax;
  }

  static EdgeInsets pagePadding(BuildContext context) {
    if (isMobile(context)) {
      return const EdgeInsets.fromLTRB(12, 12, 12, 84);
    }
    if (isTablet(context)) {
      return const EdgeInsets.fromLTRB(22, 20, 22, 38);
    }
    return const EdgeInsets.fromLTRB(30, 22, 30, 42);
  }
}

class ResponsiveAppShell extends StatelessWidget {
  const ResponsiveAppShell({
    super.key,
    required this.content,
    required this.mobileDrawer,
    required this.mobileBottomNavigation,
    required this.compactSidebar,
    required this.desktopSidebar,
  });

  final Widget content;
  final Widget mobileDrawer;
  final Widget mobileBottomNavigation;
  final Widget compactSidebar;
  final Widget desktopSidebar;

  @override
  Widget build(BuildContext context) {
    if (AppBreakpoints.isMobile(context)) {
      return Scaffold(
        drawer: mobileDrawer,
        bottomNavigationBar: mobileBottomNavigation,
        body: _ContentFrame(child: content),
      );
    }

    return Scaffold(
      body: Row(
        children: [
          if (AppBreakpoints.isTablet(context))
            compactSidebar
          else
            desktopSidebar,
          Expanded(child: _ContentFrame(child: content)),
        ],
      ),
    );
  }
}

class _ContentFrame extends StatelessWidget {
  const _ContentFrame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: AppBreakpoints.pagePadding(context),
      child: Align(
        alignment: AlignmentDirectional.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1220),
          child: child,
        ),
      ),
    );
  }
}
