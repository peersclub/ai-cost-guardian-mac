import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:macos_ui/macos_ui.dart';
import 'package:provider/provider.dart';
import 'package:window_manager/window_manager.dart';
import 'screens/dashboard_screen.dart';
import 'screens/providers_screen.dart';
import 'screens/usage_screen.dart';
import 'screens/projects_screen.dart';
import 'screens/alerts_screen.dart';
import 'screens/settings_screen.dart';
import 'services/notification_service.dart';
import 'providers/app_state_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize window manager for macOS
  await windowManager.ensureInitialized();

  WindowOptions windowOptions = const WindowOptions(
    size: Size(1400, 900),
    minimumSize: Size(1200, 700),
    center: true,
    backgroundColor: Colors.transparent,
    skipTaskbar: false,
    titleBarStyle: TitleBarStyle.hiddenInset,
    title: 'AI Cost Guardian',
  );

  await windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.show();
    await windowManager.focus();
  });

  // Initialize notifications
  await NotificationService.instance.initialize();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppStateProvider()),
      ],
      child: const AIcostGuardianApp(),
    ),
  );
}

class AIcostGuardianApp extends StatelessWidget {
  const AIcostGuardianApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MacosApp(
      title: 'AI Cost Guardian',
      theme: MacosThemeData.light(),
      darkTheme: MacosThemeData.dark(),
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _pageIndex = 0;
  final _searchController = TextEditingController();

  final List<SidebarItem> _sidebarItems = [
    const SidebarItem(
      leading: MacosIcon(CupertinoIcons.chart_pie_fill),
      label: Text('Dashboard'),
    ),
    const SidebarItem(
      leading: MacosIcon(CupertinoIcons.square_stack_3d_up_fill),
      label: Text('Providers'),
    ),
    const SidebarItem(
      leading: MacosIcon(CupertinoIcons.chart_bar_alt_fill),
      label: Text('Usage'),
    ),
    const SidebarItem(
      leading: MacosIcon(CupertinoIcons.folder_fill),
      label: Text('Projects'),
    ),
    const SidebarItem(
      leading: MacosIcon(CupertinoIcons.bell_fill),
      label: Text('Alerts'),
      trailing: MacosIconButton(
        icon: const MacosIcon(
          CupertinoIcons.circle_fill,
          size: 8,
          color: Colors.red,
        ),
        onPressed: () {},
        boxConstraints: const BoxConstraints(
          minHeight: 20,
          minWidth: 20,
          maxHeight: 20,
          maxWidth: 20,
        ),
      ),
    ),
  ];

  final List<Widget> _pages = [
    const DashboardScreen(),
    const ProvidersScreen(),
    const UsageScreen(),
    const ProjectsScreen(),
    const AlertsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return PlatformMenuBar(
      menus: [
        PlatformMenu(
          label: 'AI Cost Guardian',
          menus: [
            PlatformMenuItem(
              label: 'About AI Cost Guardian',
              onSelected: () => _showAboutDialog(context),
            ),
            const PlatformProvidedMenuItem(
              type: PlatformProvidedMenuItemType.quit,
            ),
          ],
        ),
        PlatformMenu(
          label: 'File',
          menus: [
            PlatformMenuItem(
              label: 'Export Data...',
              shortcut: const SingleActivator(LogicalKeyboardKey.keyE, meta: true),
              onSelected: () => _exportData(),
            ),
            PlatformMenuItem(
              label: 'Import Data...',
              shortcut: const SingleActivator(LogicalKeyboardKey.keyI, meta: true),
              onSelected: () => _importData(),
            ),
          ],
        ),
        PlatformMenu(
          label: 'View',
          menus: [
            PlatformMenuItem(
              label: 'Dashboard',
              shortcut: const SingleActivator(LogicalKeyboardKey.digit1, meta: true),
              onSelected: () => setState(() => _pageIndex = 0),
            ),
            PlatformMenuItem(
              label: 'Providers',
              shortcut: const SingleActivator(LogicalKeyboardKey.digit2, meta: true),
              onSelected: () => setState(() => _pageIndex = 1),
            ),
            PlatformMenuItem(
              label: 'Usage',
              shortcut: const SingleActivator(LogicalKeyboardKey.digit3, meta: true),
              onSelected: () => setState(() => _pageIndex = 2),
            ),
            PlatformMenuItem(
              label: 'Projects',
              shortcut: const SingleActivator(LogicalKeyboardKey.digit4, meta: true),
              onSelected: () => setState(() => _pageIndex = 3),
            ),
            PlatformMenuItem(
              label: 'Alerts',
              shortcut: const SingleActivator(LogicalKeyboardKey.digit5, meta: true),
              onSelected: () => setState(() => _pageIndex = 4),
            ),
          ],
        ),
      ],
      child: MacosWindow(
        sidebar: Sidebar(
          top: MacosSearchField(
            controller: _searchController,
            placeholder: 'Search',
            onChanged: (value) => _handleSearch(value),
          ),
          minWidth: 200,
          builder: (context, scrollController) {
            return SidebarItems(
              currentIndex: _pageIndex,
              onChanged: (index) => setState(() => _pageIndex = index),
              scrollController: scrollController,
              itemSize: SidebarItemSize.large,
              items: _sidebarItems,
            );
          },
          bottom: MacosListTile(
            leading: const MacosIcon(CupertinoIcons.gear),
            title: const Text('Settings'),
            onClick: () => _showSettings(context),
          ),
        ),
        child: IndexedStack(
          index: _pageIndex,
          children: _pages,
        ),
      ),
    );
  }

  void _handleSearch(String query) {
    // Implement search functionality
    print('Searching for: $query');
  }

  void _showSettings(BuildContext context) {
    showMacosSheet(
      context: context,
      builder: (_) => const SettingsScreen(),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showMacosAlertDialog(
      context: context,
      builder: (_) => MacosAlertDialog(
        appIcon: const FlutterLogo(size: 64),
        title: const Text('AI Cost Guardian'),
        message: const Text(
          'Version 1.0.0\n\n'
          'Enterprise AI Usage Tracking & Cost Management for macOS\n\n'
          'Track and manage your AI API usage across multiple providers '
          'including OpenAI, Anthropic, Google, and more.',
        ),
        primaryButton: PushButton(
          controlSize: ControlSize.large,
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('OK'),
        ),
      ),
    );
  }

  void _exportData() {
    // Implement export functionality
    print('Exporting data...');
  }

  void _importData() {
    // Implement import functionality
    print('Importing data...');
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
