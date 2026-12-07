

import 'package:flutter/material.dart';

import '../../../shared/widgets/responsive.dart';
import 'main/menu_bar.dart';
import 'main/nav_items.dart';

class HomePage extends StatefulWidget {

  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final SidebarController controller;



  @override
  void initState() {
    super.initState();
    controller = SidebarController(navItems);
  }
  @override
  Widget build(BuildContext context) {
    bool isDesktop = !Responsive.isTablet(context)&&!Responsive.isMobile(context);
    return Scaffold(
      // appBar: MainHeader(),
        drawer:isDesktop? Drawer(
          child: Sidebar(controller: controller),
        ):null,
        body: Row(
          children: [

            if(isDesktop) SizedBox(
              width: 250,
              child: Sidebar(controller: controller),
            ),
            Expanded(
              child: SidebarView(controller: controller),
            ),

          ],
        )

    );
  }
}
