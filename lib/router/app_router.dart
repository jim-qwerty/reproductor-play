import 'package:flutter/material.dart';
import '../core/extensions/context_ext.dart';
import '../features/home/view/home_page.dart';
import '../features/search/view/search_page.dart';
import '../features/library/view/library_page.dart';
import '../features/settings/view/settings_page.dart';

class RootScaffold extends StatefulWidget {
  const RootScaffold({super.key});
  @override
  State<RootScaffold> createState() => _RootScaffoldState();
}

class _RootScaffoldState extends State<RootScaffold> {
  int _index = 0;
  final _pages = const [HomePage(), SearchPage(), LibraryPage(), SettingsPage()];

  @override
  Widget build(BuildContext context) {
    final cs = context.colors;
    return Scaffold(
      body: AnimatedSwitcher(duration: const Duration(milliseconds: 200), child: _pages[_index]),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
          child: Container(
            decoration: BoxDecoration(
              color: cs.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white24),
            ),
            child: NavigationBar(
              backgroundColor: Colors.transparent,
              indicatorColor: cs.primary.withOpacity(.12),
              height: 64,
              labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
              selectedIndex: _index,
              onDestinationSelected: (i) => setState(() => _index = i),
              destinations: const [
                NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Home'),
                NavigationDestination(icon: Icon(Icons.search_rounded), selectedIcon: Icon(Icons.search_rounded), label: 'Search'),
                NavigationDestination(icon: Icon(Icons.library_music_outlined), selectedIcon: Icon(Icons.library_music_rounded), label: 'Library'),
                NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings_rounded), label: 'Settings'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
