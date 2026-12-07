import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../shared/constant/app_theme.dart';
import '../../../../shared/constant/colors.dart';
import '../../../../shared/widgets/button_c.dart';
import '../../../../shared/widgets/responsive.dart';
import '../../../auth/controller/authcontroller.dart';

const int kDashboardNavId = 1;

class MyTabBar {
  final String title;
  final IconData? icon;
  final Widget? page;
  final List<MyTabBar> children;

  const MyTabBar({
    required this.title,
    this.icon,
    this.page,
    this.children = const [],
  });

  bool get hasPage => page != null;

  bool get hasIcon => icon != null;
}

class SidebarIndex {
  final MyTabBar item;
  final int index;

  SidebarIndex(this.item, this.index);
}

List<SidebarIndex> flattenTabs(List<MyTabBar> items) {
  final result = <SidebarIndex>[];
  int index = 0;
  void walk(List<MyTabBar> nodes) {
    for (final node in nodes) {
      if (node.hasPage) {
        result.add(SidebarIndex(node, index));
        index++;
      }
      if (node.children.isNotEmpty) walk(node.children);
    }
  }

  walk(items);
  return result;
}

class SidebarController extends ChangeNotifier {
  SidebarController(this.tabs) : flatTabs = flattenTabs(tabs);

  final List<MyTabBar> tabs;
  final List<SidebarIndex> flatTabs;
  int _index = 0;

  int get index => _index;

  Widget get currentPage => flatTabs[_index].item.page!;

  void jumpToIndex(int index) {
    if (_index == index) return;
    _index = index;
    notifyListeners();
  }

  int indexOf(MyTabBar item) =>
      flatTabs.firstWhere((e) => e.item == item).index;
}

// ── Sidebar ───────────────────────────────────────────────────────────────────

class Sidebar extends StatelessWidget {
  final SidebarController controller;
  final Widget? footer;

  const Sidebar({super.key, required this.controller, this.footer});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      decoration: BoxDecoration(
        color: MyAppColors.primary,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 12,
            offset: const Offset(2, 0),
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(color: MyAppColors.primary2),
        child: Column(
          children: [
            // // ── Logo / App brand ────────────────────────────────────────────
            Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(color: MyAppColors.primary),
              child: Row(
                children: [

                  const Text(
                    'EAKAC Payroll',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),

            // ── Nav items ───────────────────────────────────────────────────
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 10,
                ),
                children: controller.tabs.map((item) {
                  return _SidebarNode(item: item, controller: controller);
                }).toList(),
              ),
            ),

            // ── Footer ──────────────────────────────────────────────────────
            // if (footer != null)
            //   Container(
            //     decoration: BoxDecoration(
            //       border: Border(
            //         top: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
            //       ),
            //     ),
            //     child: footer!,
            //   ),
          ],
        ),
      ),
    );
  }
}

// ── Sidebar node (leaf or expandable) ────────────────────────────────────────

class _SidebarNode extends StatelessWidget {
  final MyTabBar item;
  final SidebarController controller;
  final int depth;

  const _SidebarNode({
    required this.item,
    required this.controller,
    this.depth = 0,
  });

  @override
  Widget build(BuildContext context) {
    final hasChildren = item.children.isNotEmpty;
    final hasPage = item.hasPage;

    if (!hasChildren) {
      final index = controller.indexOf(item);
      return AnimatedBuilder(
        animation: controller,
        builder: (_, __) {
          final selected = controller.index == index;
          return _NavTile(
            title: item.title,
            icon: item.icon,
            selected: selected,
            depth: depth,
            onTap: () => controller.jumpToIndex(index),
          );
        },
      );
    }

    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        final selected =
            hasPage && controller.flatTabs[controller.index].item == item;
        return _ExpandableTile(
          title: item.title,
          icon: item.icon,
          selected: selected,
          depth: depth,
          onTap: hasPage
              ? () => controller.jumpToIndex(controller.indexOf(item))
              : null,
          children: item.children.map((child) {
            return _SidebarNode(
              item: child,
              controller: controller,
              depth: depth + 1,
            );
          }).toList(),
        );
      },
    );
  }
}

// ── Leaf nav tile ─────────────────────────────────────────────────────────────

class _NavTile extends StatefulWidget {
  final String title;
  final IconData? icon;
  final bool selected;
  final int depth;
  final VoidCallback onTap;

  const _NavTile({
    required this.title,
    this.icon,
    required this.selected,
    required this.depth,
    required this.onTap,
  });

  @override
  State<_NavTile> createState() => _NavTileState();
}

class _NavTileState extends State<_NavTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          margin: const EdgeInsets.symmetric(vertical: 2),
          padding: EdgeInsets.only(
            left: 12.0 + (widget.depth * 12),
            right: 12,
            top: 10,
            bottom: 10,
          ),
          decoration: BoxDecoration(
            color: widget.selected
                ? const Color(0xFF3B82F6)
                : _hovered
                ? Colors.white.withValues(alpha: 0.07)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              if (widget.icon != null)
                Icon(
                  widget.icon,
                  size: 18,
                  color: widget.selected
                      ? Colors.white
                      : Colors.white.withValues(alpha: 0.65),
                )
              else
                SizedBox(
                  width: 18,
                  child: Center(
                    child: Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        color: widget.selected
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.4),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  widget.title,
                  style: TextStyle(
                    color: widget.selected
                        ? Colors.white
                        : Colors.white.withValues(alpha: 0.75),
                    fontSize: 13.5,
                    fontWeight: widget.selected
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Expandable group tile ─────────────────────────────────────────────────────

class _ExpandableTile extends StatelessWidget {
  final String title;
  final IconData? icon;
  final bool selected;
  final int depth;
  final List<Widget> children;
  final VoidCallback? onTap;

  const _ExpandableTile({
    required this.title,
    this.icon,
    required this.selected,
    required this.depth,
    required this.children,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        tilePadding: EdgeInsets.only(left: 12.0 + (depth * 12), right: 12),
        leading: icon != null
            ? Icon(icon, size: 18, color: Colors.white.withValues(alpha: 0.75))
            : null,
        title: Text(
          title,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.85),
            fontSize: 13.5,
            fontWeight: FontWeight.w500,
          ),
        ),
        collapsedIconColor: Colors.white.withValues(alpha: 0.5),
        iconColor: Colors.white.withValues(alpha: 0.8),
        children: children,
      ),
    );
  }
}

// ── SidebarView (content area) ────────────────────────────────────────────────

class SidebarView extends StatefulWidget {
  final SidebarController controller;

  const SidebarView({super.key, required this.controller});

  @override
  State<SidebarView> createState() => _SidebarViewState();
}

class _SidebarViewState extends State<SidebarView> {
  late final GlobalKey<NavigatorState> _navKey;
  int? _lastIndex;

  @override
  void initState() {
    super.initState();
    _navKey = Get.nestedKey(kDashboardNavId)!;
    _lastIndex = widget.controller.index;
    widget.controller.addListener(_handleTabChange);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_handleTabChange);
    super.dispose();
  }

  void _handleTabChange() {
    if (_lastIndex == widget.controller.index) return;
    _lastIndex = widget.controller.index;
    _navKey.currentState?.pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => widget.controller.currentPage),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop =
        !Responsive.isTablet(context) && !Responsive.isMobile(context);
    return Scaffold(
      drawer: !isDesktop
          ? Drawer(child: Sidebar(controller: widget.controller))
          : null,
      appBar: MainHeader(autoImplyLeading: !isDesktop),
      body: Navigator(
        key: _navKey,
        onGenerateRoute: (settings) => MaterialPageRoute(
          settings: settings,
          builder: (_) => widget.controller.currentPage,
        ),
      ),
    );
  }
}

AppBar MainHeader({bool autoImplyLeading = false}) => AppBar(
  automaticallyImplyLeading: autoImplyLeading,
  backgroundColor: MyAppColors.primary,
  foregroundColor: Colors.white,
  elevation: 0,
  title: autoImplyLeading
      ? Text(
          'EAKAC Payroll',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 17,
            letterSpacing: 0.4,
          ),
        )
      : null,
  actions: [
    Obx(() {
      return IconButton(
        tooltip: 'Toggle theme',
        icon: Icon(
          themeController.isDark.value
              ? Icons.light_mode_outlined
              : Icons.dark_mode_outlined,
          color: Colors.white70,
        ),
        onPressed: () {
          themeController.toggleTheme();
        },
      );
    }),

    const SizedBox(width: 4),
    // user name chip
    Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.person_outline, color: Colors.white70, size: 16),
          const SizedBox(width: 6),
          Obx(
            () => Text(
              authController.currentProfile.value.name,
              style: const TextStyle(color: Colors.white, fontSize: 13),
            ),
          ),
        ],
      ),
    ),
    const SizedBox(width: 8),
    const LogOutButton(),
    const SizedBox(width: 10),
  ],
);
